import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:app/core/utils/app_env.dart';
import 'package:app/core/utils/endpoints.dart';
import 'package:app/core/services/secure_storage_service.dart';

// ── Events ────────────────────────────────────────────────────────────────────

sealed class BusTrackingEvent {}

class BusConnectedEvent extends BusTrackingEvent {}

class BusLocationUpdateEvent extends BusTrackingEvent {
  final double lat;
  final double lng;
  final String? recordedAt;
  BusLocationUpdateEvent({required this.lat, required this.lng, this.recordedAt});
}

class BusEtaEvent extends BusTrackingEvent {
  final String? nextStopName;
  final int etaMinutes;
  final double? distanceKm;
  BusEtaEvent({this.nextStopName, required this.etaMinutes, this.distanceKm});
}

class BusArrivingEvent extends BusTrackingEvent {
  final String? nextStopName;
  BusArrivingEvent({this.nextStopName});
}

class BusStudentPickedUpEvent extends BusTrackingEvent {
  final String studentId;
  final bool pickedUp;
  final String? pickedAt;
  BusStudentPickedUpEvent({
    required this.studentId,
    required this.pickedUp,
    this.pickedAt,
  });
}

class BusTripFinishedEvent extends BusTrackingEvent {}

class BusSocketErrorEvent extends BusTrackingEvent {
  final String message;
  BusSocketErrorEvent(this.message);
}

class BusDisconnectedEvent extends BusTrackingEvent {}

// ── Socket ────────────────────────────────────────────────────────────────────

class BusTrackingSocket {
  WebSocketChannel? _channel;
  StreamSubscription? _sub;
  final _ctrl = StreamController<BusTrackingEvent>.broadcast();

  Stream<BusTrackingEvent> get events => _ctrl.stream;

  bool _disposed = false;
  int _retryCount = 0;
  static const int _maxRetries = 8;
  Timer? _retryTimer;
  String? _tripId;

  static String _wsBase() {
    return AppEnvironment.baseUrl
        .replaceFirst('https://', 'wss://')
        .replaceFirst('http://', 'ws://');
  }

  Future<void> connect(String tripId) async {
    _disposed = false;
    _tripId = tripId;
    _retryCount = 0;
    await _doConnect(tripId);
  }

  Future<void> _doConnect(String tripId) async {
    final token = await SecureStorageService.getToken();
    if (token == null || _disposed) return;

    final uri = Uri.parse(
      '${_wsBase()}${BusTrackingEndpoints.ws}?tripId=${Uri.encodeQueryComponent(tripId)}',
    );

    try {
      _channel = IOWebSocketChannel.connect(
        uri,
        headers: {'Authorization': 'Bearer $token'},
      );
      _sub = _channel!.stream.listen(
        _onData,
        onError: _onError,
        onDone: _onDone,
        cancelOnError: false,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('[BusSocket] connect error: $e');
      _scheduleRetry(tripId);
    }
  }

  void _onData(dynamic raw) {
    _retryCount = 0;
    try {
      final json = jsonDecode(raw as String) as Map<String, dynamic>;
      final type = json['type'] as String?;
      final data = json['data'] as Map<String, dynamic>? ?? {};
      final event = switch (type) {
        'connected'        => BusConnectedEvent(),
        'location_update'  => BusLocationUpdateEvent(
            lat: (data['lat'] as num).toDouble(),
            lng: (data['lng'] as num).toDouble(),
            recordedAt: data['recordedAt'] as String?,
          ),
        'bus_eta'          => BusEtaEvent(
            nextStopName: data['nextStopName'] as String?,
            etaMinutes: (data['etaMinutes'] as num?)?.toInt() ?? 0,
            distanceKm: (data['distanceKm'] as num?)?.toDouble(),
          ),
        'bus_arriving'     => BusArrivingEvent(
            nextStopName: data['nextStopName'] as String?,
          ),
        'student_picked_up' => BusStudentPickedUpEvent(
            studentId: data['studentId'] as String? ?? '',
            pickedUp: data['pickedUp'] as bool? ?? false,
            pickedAt: data['pickedAt'] as String?,
          ),
        'trip_finished'    => BusTripFinishedEvent(),
        'error'            => BusSocketErrorEvent(
            json['message'] as String? ?? 'Unknown error',
          ),
        _                  => null,
      };
      if (event != null && !_ctrl.isClosed) _ctrl.add(event);
    } catch (e) {
      if (kDebugMode) debugPrint('[BusSocket] parse error: $e');
    }
  }

  void _onError(Object error) {
    if (kDebugMode) debugPrint('[BusSocket] error: $error');
    if (!_ctrl.isClosed) _ctrl.add(BusDisconnectedEvent());
    if (_tripId != null) _scheduleRetry(_tripId!);
  }

  void _onDone() {
    if (_disposed) return;
    if (!_ctrl.isClosed) _ctrl.add(BusDisconnectedEvent());
    if (_tripId != null) _scheduleRetry(_tripId!);
  }

  void _scheduleRetry(String tripId) {
    if (_disposed || _retryCount >= _maxRetries) return;
    final delay = Duration(seconds: min(2 << _retryCount, 60));
    _retryCount++;
    _retryTimer?.cancel();
    _retryTimer = Timer(delay, () => _doConnect(tripId));
  }

  // ── Driver send methods ─────────────────────────────────────────────────────

  void sendLocation(double lat, double lng) {
    _send({'type': 'location', 'lat': lat, 'lng': lng});
  }

  void sendPickup(String studentId, {required bool pickedUp, double? lat, double? lng}) {
    _send({
      'type': 'pickup',
      'studentId': studentId,
      'pickedUp': pickedUp,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
    });
  }

  void sendFinish() => _send({'type': 'finish'});

  void _send(Map<String, dynamic> payload) {
    try {
      _channel?.sink.add(jsonEncode(payload));
    } catch (e) {
      if (kDebugMode) debugPrint('[BusSocket] send error: $e');
    }
  }

  void disconnect() {
    _disposed = true;
    _retryTimer?.cancel();
    _sub?.cancel();
    _channel?.sink.close();
    _tripId = null;
  }

  void dispose() {
    disconnect();
    _ctrl.close();
  }
}
