import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/bus_tracking_datasource.dart';
import '../../data/datasources/bus_tracking_socket.dart';
import '../../data/models/bus_tracking_model.dart';
import 'bus_tracking_state.dart';

class BusTrackingCubit extends Cubit<BusTrackingState> {
  final BusTrackingDatasource _ds;
  final BusTrackingSocket _socket = BusTrackingSocket();

  StreamSubscription? _socketSub;
  Timer? _pollTimer;
  Timer? _noTripWatchTimer;
  String? _studentId;
  String? _currentTripId;

  BusTrackingCubit(this._ds) : super(BusTrackingInitial());

  // ── Public API ──────────────────────────────────────────────────────────────

  Future<void> load() async {
    emit(BusTrackingLoading());
    await _fetchContext();
  }

  Future<void> refresh() async => _fetchContext();

  // ── Internal ────────────────────────────────────────────────────────────────

  Future<void> _fetchContext() async {
    try {
      final ctx = await _ds.getMyTracking();
      _applyContext(ctx);
    } catch (e) {
      if (!isClosed) emit(BusTrackingError(e.toString()));
    }
  }

  void _applyContext(StudentTrackingContext ctx) {
    if (isClosed) return;

    if (ctx.busStudent == null) {
      emit(BusTrackingNoBus());
      return;
    }

    // Cache the student's own ID from context for filtering picked-up events
    _studentId ??= ctx.busStudent!.studentId;

    final trip = ctx.activeTrip;
    if (trip == null) {
      _disconnectSocket();
      _startNoTripWatch();
      emit(BusTrackingNoActiveTrip(busNumber: ctx.busStudent!.busNumber));
      return;
    }

    _stopNoTripWatch();

    // If trip changed, reconnect socket
    if (trip.id != _currentTripId) {
      _disconnectSocket();
      _currentTripId = trip.id;
      _connectSocket(trip.id);
    }

    if (state is! BusTrackingLive) {
      emit(BusTrackingLive(
        trip: trip,
        busLat: trip.lat,
        busLng: trip.lng,
      ));
    }
  }

  void _connectSocket(String tripId) {
    _socketSub?.cancel();
    _socketSub = _socket.events.listen(_handleSocketEvent);
    _socket.connect(tripId);
  }

  void _handleSocketEvent(BusTrackingEvent event) {
    if (isClosed) return;
    final live = state is BusTrackingLive ? state as BusTrackingLive : null;

    switch (event) {
      case BusConnectedEvent():
        _stopPoll();
        if (live != null) emit(live.copyWith(wsConnected: true));

      case BusLocationUpdateEvent(:final lat, :final lng):
        if (live != null) emit(live.copyWith(busLat: lat, busLng: lng));

      case BusEtaEvent(:final etaMinutes, :final nextStopName):
        if (live != null) {
          emit(live.copyWith(
            etaMinutes: etaMinutes,
            nextStopName: nextStopName,
            arriving: false,
          ));
        }

      case BusArrivingEvent(:final nextStopName):
        if (live != null) {
          emit(live.copyWith(
            arriving: true,
            nextStopName: nextStopName,
          ));
        }

      case BusStudentPickedUpEvent(:final studentId, :final pickedUp):
        if (studentId == _studentId && live != null) {
          emit(live.copyWith(pickedUp: pickedUp));
        }

      case BusTripFinishedEvent():
        _disconnectSocket();
        _stopPoll();
        _currentTripId = null;
        _fetchContext();

      case BusDisconnectedEvent():
        if (live != null) {
          emit(live.copyWith(wsConnected: false));
          _startFallbackPoll();
        }

      case BusSocketErrorEvent():
        break;
    }
  }

  void _startFallbackPoll() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 20), (_) async {
      final tripId = _currentTripId;
      if (tripId == null) return;
      try {
        final loc = await _ds.getLatestLocation(tripId);
        if (loc != null && !isClosed && state is BusTrackingLive) {
          final live = state as BusTrackingLive;
          emit(live.copyWith(
            busLat: (loc['lat'] as num?)?.toDouble(),
            busLng: (loc['lng'] as num?)?.toDouble(),
          ));
        }
      } catch (_) {}
    });
  }

  void _stopPoll() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  void _startNoTripWatch() {
    if (_noTripWatchTimer != null) return;
    _noTripWatchTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _fetchContext(),
    );
  }

  void _stopNoTripWatch() {
    _noTripWatchTimer?.cancel();
    _noTripWatchTimer = null;
  }

  void _disconnectSocket() {
    _socketSub?.cancel();
    _socket.disconnect();
    _stopPoll();
  }

  @override
  Future<void> close() {
    _stopNoTripWatch();
    _disconnectSocket();
    _socket.dispose();
    return super.close();
  }
}
