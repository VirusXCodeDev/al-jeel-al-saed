import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/bus_tracking_model.dart';

class BusTrackingDatasource {
  final ApiService _api;
  BusTrackingDatasource(this._api);

  Future<StudentTrackingContext> getMyTracking() async {
    final res = await _api.get(BusTrackingEndpoints.myTracking)
        as Map<String, dynamic>;
    final data = res['data'];
    if (data == null) return const StudentTrackingContext();
    return StudentTrackingContext.fromJson(data as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>?> getLatestLocation(String tripId) async {
    final res = await _api.get(BusTrackingEndpoints.latestLocation(tripId))
        as Map<String, dynamic>;
    return res['data'] as Map<String, dynamic>?;
  }
}
