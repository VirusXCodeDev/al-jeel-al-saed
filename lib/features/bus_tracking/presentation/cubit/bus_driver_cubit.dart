import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/services/local_notifications_service.dart';
import '../../data/datasources/bus_driver_datasource.dart';
import '../../data/datasources/bus_tracking_socket.dart';
import '../../data/datasources/radar_datasource.dart';
import '../../data/models/radar_model.dart';
import 'bus_driver_state.dart';

enum RadarSubmitResult { success, alreadyExists, rateLimited, noLocation, noPermission, unknown }

class BusDriverCubit extends Cubit<BusDriverState> {
  final BusDriverDatasource _ds;
  final RadarDatasource _radarDs = RadarDatasource(ApiService());
  final BusTrackingSocket _socket = BusTrackingSocket();

  StreamSubscription? _socketSub;
  StreamSubscription<Position>? _gpsSub;
  Timer? _pollTimer;
  Timer? _radarTimer;
  bool _wsConnected = false;
  final Set<String> _alertedRadarIds = {};

  BusDriverCubit(this._ds) : super(BusDriverInitial());

  // ── Public ──────────────────────────────────────────────────────────────────

  Future<void> load() async {
    emit(BusDriverLoading());
    try {
      final bus = await _ds.getMyBus();
      final trip = bus.activeTrip;
      if (trip == null) {
        emit(BusDriverReady(bus: bus));
      } else {
        final students = await _ds.getTripStudents(trip.id);
        emit(BusDriverTripActive(
          tripId: trip.id,
          tripType: trip.type,
          bus: bus,
          students: students,
        ));
        _connectSocket(trip.id);
        await _startGps(trip.id);
      }
    } catch (e) {
      if (!isClosed) emit(BusDriverError(ApiError.messageFrom(e)));
    }
  }

  Future<void> startTrip(String type) async {
    final ready = state;
    if (ready is! BusDriverReady) return;
    emit(ready.copyWith(startingTripType: type));
    try {
      final tripId = await _ds.startTrip(busId: ready.bus.id, type: type);
      final students = await _ds.getTripStudents(tripId);
      if (!isClosed) {
        emit(BusDriverTripActive(
          tripId: tripId,
          tripType: type,
          bus: ready.bus,
          students: students,
        ));
      }
      _connectSocket(tripId);
      await _startGps(tripId);
    } catch (e) {
      if (!isClosed) emit(BusDriverError(ApiError.messageFrom(e)));
    }
  }

  Future<void> markPickup(String studentId) async {
    final active = state;
    if (active is! BusDriverTripActive) return;

    final lat = active.currentLat;
    final lng = active.currentLng;

    // Optimistic update
    final updated = active.students.map((s) {
      if (s.studentId != studentId) return s;
      return s.copyWith(pickedUp: true, pickedAt: DateTime.now().toIso8601String());
    }).toList();
    emit(active.copyWith(students: updated));

    // WS broadcast + REST confirmation
    _socket.sendPickup(studentId, pickedUp: true, lat: lat, lng: lng);
    try {
      await _ds.markStudentPickup(
        tripId: active.tripId,
        studentId: studentId,
        pickedUp: true,
        lat: lat,
        lng: lng,
      );
      // Refresh student list from server
      final fresh = await _ds.getTripStudents(active.tripId);
      if (!isClosed && state is BusDriverTripActive) {
        emit((state as BusDriverTripActive).copyWith(students: fresh));
      }
    } catch (_) {}
  }

  Future<void> finishTrip() async {
    final active = state;
    if (active is! BusDriverTripActive) return;
    emit(active.copyWith(isFinishing: true));

    _socket.sendFinish();
    try {
      await _ds.updateTripStatus(
        tripId: active.tripId,
        status: 'COMPLETED',
      );
    } catch (_) {}

    _disconnectAll();
    await load();
  }

  // ── Socket ──────────────────────────────────────────────────────────────────

  void _connectSocket(String tripId) {
    _socketSub?.cancel();
    _socketSub = _socket.events.listen(_handleSocketEvent);
    _socket.connect(tripId);
  }

  void _handleSocketEvent(BusTrackingEvent event) {
    if (isClosed) return;
    final active = state is BusDriverTripActive ? state as BusDriverTripActive : null;

    switch (event) {
      case BusConnectedEvent():
        _wsConnected = true;
        if (active != null) emit(active.copyWith(wsConnected: true));

      case BusStudentPickedUpEvent(:final studentId, :final pickedUp, :final pickedAt):
        if (active != null) {
          final students = active.students.map((s) {
            if (s.studentId != studentId) return s;
            return s.copyWith(pickedUp: pickedUp, pickedAt: pickedAt);
          }).toList();
          emit(active.copyWith(students: students));
        }

      case BusTripFinishedEvent():
        _disconnectAll();
        load();

      case BusDisconnectedEvent():
        _wsConnected = false;
        if (active != null) emit(active.copyWith(wsConnected: false));

      default:
        break;
    }
  }

  // ── GPS ─────────────────────────────────────────────────────────────────────

  Future<void> _startGps(String tripId) async {
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) { return; }

      const settings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // metres — limits update frequency
      );

      _gpsSub?.cancel();
      _gpsSub = Geolocator.getPositionStream(locationSettings: settings)
          .listen((pos) => _onPosition(pos, tripId));

      _startRadarPolling();
    } catch (_) {}
  }

  void _onPosition(Position pos, String tripId) {
    final lat = pos.latitude;
    final lng = pos.longitude;

    // Update state with current location
    if (!isClosed && state is BusDriverTripActive) {
      emit((state as BusDriverTripActive).copyWith(currentLat: lat, currentLng: lng));
    }

    if (_wsConnected) {
      _socket.sendLocation(lat, lng);
    } else {
      _ds.postLocationFallback(tripId: tripId, lat: lat, lng: lng).catchError((_) {});
    }
  }

  // ── Radar polling ─────────────────────────────────────────────────────────────

  void _startRadarPolling() {
    _radarTimer?.cancel();
    _pollRadars();
    _radarTimer = Timer.periodic(const Duration(seconds: 10), (_) => _pollRadars());
  }

  Future<void> _pollRadars() async {
    final active = state;
    if (active is! BusDriverTripActive) return;
    final lat = active.currentLat;
    final lng = active.currentLng;
    if (lat == null || lng == null) return;

    try {
      final radars = await _radarDs.getNearby(lat: lat, lng: lng);
      if (!isClosed && state is BusDriverTripActive) {
        emit((state as BusDriverTripActive).copyWith(nearbyRadars: radars));
      }
      _processRadarAlerts(radars);
    } catch (_) {}
  }

  void _processRadarAlerts(List<RadarModel> radars) {
    final presentIds = radars.map((r) => r.id).toSet();
    final farIds = radars.where((r) => r.distance > 0.75).map((r) => r.id).toSet();
    _alertedRadarIds.removeWhere((id) => !presentIds.contains(id) || farIds.contains(id));

    for (final radar in radars) {
      if (radar.distance <= 0.5 && !_alertedRadarIds.contains(radar.id)) {
        _alertedRadarIds.add(radar.id);
        _fireRadarAlert(radar);
      }
    }
  }

  void _fireRadarAlert(RadarModel radar) {
    final s = S.current;
    final name = radar.name ?? s.driver_radar_speed_camera;
    LocalNotificationService.showRadarAlert(
      title: s.driver_radar_approaching,
      body: s.driver_radar_approaching_body(name, '${radar.distanceMetres}'),
    );
  }

  Future<RadarSubmitResult> submitRadar() async {
    final active = state;
    if (active is! BusDriverTripActive) return RadarSubmitResult.unknown;
    final lat = active.currentLat;
    final lng = active.currentLng;
    if (lat == null || lng == null) return RadarSubmitResult.noLocation;

    emit(active.copyWith(isSubmittingRadar: true));
    try {
      await _radarDs.submitRadar(lat: lat, lng: lng);
      if (!isClosed && state is BusDriverTripActive) {
        emit((state as BusDriverTripActive).copyWith(isSubmittingRadar: false));
      }
      return RadarSubmitResult.success;
    } catch (e) {
      if (!isClosed && state is BusDriverTripActive) {
        emit((state as BusDriverTripActive).copyWith(isSubmittingRadar: false));
      }
      if (e is ApiError) {
        return switch (e.statusCode) {
          409 => RadarSubmitResult.alreadyExists,
          429 => RadarSubmitResult.rateLimited,
          403 => RadarSubmitResult.noPermission,
          _ => RadarSubmitResult.unknown,
        };
      }
      return RadarSubmitResult.unknown;
    }
  }

  // ── Cleanup ──────────────────────────────────────────────────────────────────

  void _disconnectAll() {
    _gpsSub?.cancel();
    _gpsSub = null;
    _socketSub?.cancel();
    _socket.disconnect();
    _pollTimer?.cancel();
    _radarTimer?.cancel();
    _radarTimer = null;
    _alertedRadarIds.clear();
    _wsConnected = false;
  }

  @override
  Future<void> close() {
    _disconnectAll();
    _socket.dispose();
    return super.close();
  }
}
