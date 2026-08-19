import '../../data/models/bus_driver_model.dart';
import '../../data/models/radar_model.dart';

sealed class BusDriverState {}

final class BusDriverInitial extends BusDriverState {}

final class BusDriverLoading extends BusDriverState {}

final class BusDriverNoBus extends BusDriverState {}

final class BusDriverReady extends BusDriverState {
  final DriverBusModel bus;
  final String? startingTripType;

  BusDriverReady({required this.bus, this.startingTripType});

  BusDriverReady copyWith({
    DriverBusModel? bus,
    String? startingTripType,
    bool clearStarting = false,
  }) =>
      BusDriverReady(
        bus: bus ?? this.bus,
        startingTripType:
            clearStarting ? null : (startingTripType ?? this.startingTripType),
      );
}

final class BusDriverTripActive extends BusDriverState {
  final String tripId;
  final String tripType;
  final DriverBusModel bus;
  final List<TripStudentModel> students;
  final bool wsConnected;
  final bool isFinishing;
  final double? currentLat;
  final double? currentLng;
  final List<RadarModel> nearbyRadars;
  final bool isSubmittingRadar;

  BusDriverTripActive({
    required this.tripId,
    required this.tripType,
    required this.bus,
    required this.students,
    this.wsConnected = false,
    this.isFinishing = false,
    this.currentLat,
    this.currentLng,
    this.nearbyRadars = const [],
    this.isSubmittingRadar = false,
  });

  int get pickedUpCount => students.where((s) => s.pickedUp).length;
  bool get allPickedUp =>
      students.isNotEmpty && pickedUpCount == students.length;

  RadarModel? get approachingRadar {
    final alerting = nearbyRadars.where((r) => r.distance <= 0.5).toList()
      ..sort((a, b) => a.distance.compareTo(b.distance));
    return alerting.firstOrNull;
  }

  BusDriverTripActive copyWith({
    List<TripStudentModel>? students,
    bool? wsConnected,
    bool? isFinishing,
    double? currentLat,
    double? currentLng,
    List<RadarModel>? nearbyRadars,
    bool? isSubmittingRadar,
  }) =>
      BusDriverTripActive(
        tripId: tripId,
        tripType: tripType,
        bus: bus,
        students: students ?? this.students,
        wsConnected: wsConnected ?? this.wsConnected,
        isFinishing: isFinishing ?? this.isFinishing,
        currentLat: currentLat ?? this.currentLat,
        currentLng: currentLng ?? this.currentLng,
        nearbyRadars: nearbyRadars ?? this.nearbyRadars,
        isSubmittingRadar: isSubmittingRadar ?? this.isSubmittingRadar,
      );
}

final class BusDriverError extends BusDriverState {
  final String message;
  BusDriverError(this.message);
}
