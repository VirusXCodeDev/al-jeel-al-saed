import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/bus_driver_model.dart';

class BusDriverDatasource {
  final ApiService _api;
  BusDriverDatasource(this._api);

  Future<DriverBusModel> getMyBus() async {
    final res = await _api.get(BusTrackingEndpoints.myBus) as Map<String, dynamic>;
    return DriverBusModel.fromJson(res['data'] as Map<String, dynamic>);
  }

  Future<String> startTrip({required String busId, required String type}) async {
    final res = await _api.post(
      BusTrackingEndpoints.startTrip,
      {'busId': busId, 'type': type},
    ) as Map<String, dynamic>;
    final data = res['data'] as Map<String, dynamic>;
    return data['id'] as String;
  }

  Future<List<TripStudentModel>> getTripStudents(String tripId) async {
    final res = await _api.get(
      BusTrackingEndpoints.tripStudents(tripId),
    ) as Map<String, dynamic>;
    final raw = res['data'] as List<dynamic>? ?? [];
    return raw
        .map((e) => TripStudentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> markStudentPickup({
    required String tripId,
    required String studentId,
    required bool pickedUp,
    double? lat,
    double? lng,
  }) async {
    await _api.patch(
      BusTrackingEndpoints.studentPickup(tripId, studentId),
      body: <String, dynamic>{
        'pickedUp': pickedUp,
        if (lat != null) 'lat': lat,
        if (lng != null) 'lng': lng,
      },
    );
  }

  Future<void> updateTripStatus({
    required String tripId,
    required String status,
  }) async {
    await _api.patch(
      BusTrackingEndpoints.tripStatus(tripId),
      body: {'tripId': tripId, 'status': status},
    );
  }

  Future<void> postLocationFallback({
    required String tripId,
    required double lat,
    required double lng,
  }) async {
    await _api.post(
      BusTrackingEndpoints.tripLocation(tripId),
      {
        'tripId': tripId,
        'latitude': lat,
        'longitude': lng,
        'recordedAt': DateTime.now().toUtc().toIso8601String(),
      },
    );
  }
}
