import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/lesson_details_model.dart';

class LessonsRemoteDatasource {
  final ApiService _api;
  LessonsRemoteDatasource(this._api);

  Future<LessonDetailsModel> getLesson(String id) async {
    final res = await _api.get(LessonsEndpoints.details(id));
    return LessonDetailsModel.fromJson(res['data'] as Map<String, dynamic>);
  }

  Future<void> markProgress(String id, {required bool completed}) async {
    await _api.post(
      LessonsEndpoints.progress(id),
      {'completed': completed},
    );
  }
}
