import '../../data/models/bus_tracking_model.dart';

sealed class BusTrackingState {}

final class BusTrackingInitial extends BusTrackingState {}

final class BusTrackingLoading extends BusTrackingState {}

/// Student has no bus assigned
final class BusTrackingNoBus extends BusTrackingState {}

/// Bus assigned but no trip is currently active
final class BusTrackingNoActiveTrip extends BusTrackingState {
  final String? busNumber;
  BusTrackingNoActiveTrip({this.busNumber});
}

/// Active trip — updates in real time via WebSocket
final class BusTrackingLive extends BusTrackingState {
  final ActiveTripModel trip;
  final int? etaMinutes;
  final String? nextStopName;
  final bool arriving;
  final bool pickedUp;
  final double? busLat;
  final double? busLng;
  final bool wsConnected;

  BusTrackingLive({
    required this.trip,
    this.etaMinutes,
    this.nextStopName,
    this.arriving = false,
    this.pickedUp = false,
    this.busLat,
    this.busLng,
    this.wsConnected = false,
  });

  BusTrackingLive copyWith({
    int? etaMinutes,
    String? nextStopName,
    bool? arriving,
    bool? pickedUp,
    double? busLat,
    double? busLng,
    bool? wsConnected,
  }) =>
      BusTrackingLive(
        trip: trip,
        etaMinutes: etaMinutes ?? this.etaMinutes,
        nextStopName: nextStopName ?? this.nextStopName,
        arriving: arriving ?? this.arriving,
        pickedUp: pickedUp ?? this.pickedUp,
        busLat: busLat ?? this.busLat,
        busLng: busLng ?? this.busLng,
        wsConnected: wsConnected ?? this.wsConnected,
      );
}

final class BusTrackingError extends BusTrackingState {
  final String message;
  BusTrackingError(this.message);
}
