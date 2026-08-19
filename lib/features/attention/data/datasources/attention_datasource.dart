import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/attention_summary_model.dart';

class AttentionDatasource {
  final ApiService _api;
  AttentionDatasource(this._api);

  Future<AttentionSummaryModel> getSummary() async {
    final res = await _api.get(AttentionEndpoints.summary) as Map<String, dynamic>;
    return AttentionSummaryModel.fromJson(
        res['data'] as Map<String, dynamic>? ?? {});
  }
}
