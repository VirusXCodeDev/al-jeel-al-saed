import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/radar_model.dart';

class RadarDatasource {
  final ApiService _api;
  RadarDatasource(this._api);

  Future<List<RadarModel>> getNearby({
    required double lat,
    required double lng,
    double radius = 0.75,
  }) async {
    final res = await _api.get(
      RadarEndpoints.nearby,
      queryParameters: {
        'lat': lat,
        'lng': lng,
        'radius': radius,
      },
    ) as Map<String, dynamic>;
    final raw = res['data'] as List<dynamic>? ?? [];
    return raw
        .map((e) => RadarModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> submitRadar({
    required double lat,
    required double lng,
    String? name,
  }) async {
    await _api.post(
      RadarEndpoints.submit,
      {
        'lat': lat,
        'lng': lng,
        if (name != null) 'name': name,
      },
    );
  }
}
