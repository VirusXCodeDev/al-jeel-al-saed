import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/chapter_model.dart';
import '../models/course_details_model.dart';
import '../models/course_model.dart';
import '../models/lesson_detail_model.dart';

class CoursesRemoteDatasource {
  final ApiService _api;
  CoursesRemoteDatasource(this._api);

  Future<CoursesPage> getCourses({
    int page = 1,
    int limit = 10,
    String? search,
    String? sort,
    String? levelId,
    String? teacherId,
    String? categoryId,
    String? term,
    String? type,
    bool? isFree,
  }) async {
    final params = <String, dynamic>{
      'page': page,
      'limit': limit,
      'shape': 'summary',
      if (search case final s? when s.isNotEmpty) 'search': s,
      if (sort case final s?) 'sort': s,
      if (levelId case final s?) 'levelId': s,
      if (teacherId case final s?) 'teacherId': s,
      if (categoryId case final s?) 'categoryId': s,
      if (term case final s?) 'term': s,
      if (type case final s?) 'type': s,
      if (isFree case final b?) 'isFree': b,
    };

    final response = await _api.get(
      CoursesEndpoints.list,
      queryParameters: params,
    ) as Map<String, dynamic>;

    return CoursesPage.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<ChaptersPage> getChapters({
    required String courseId,
    int page = 1,
    int limit = 50,
  }) async {
    final response = await _api.get(
      ChaptersEndpoints.list,
      queryParameters: {'courseId': courseId, 'page': page, 'limit': limit},
    ) as Map<String, dynamic>;
    return ChaptersPage.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<List<LessonDetailModel>> getLessons({
    required String chapterId,
  }) async {
    final response = await _api.get(
      LessonsEndpoints.list,
      queryParameters: {'chapterId': chapterId, 'limit': 50},
    ) as Map<String, dynamic>;
    final data = response['data'];
    final List<dynamic> items;
    if (data is List) {
      items = data;
    } else if (data is Map<String, dynamic>) {
      items = data['items'] as List<dynamic>? ?? [];
    } else {
      items = [];
    }
    return items
        .map((l) => LessonDetailModel.fromJson(l as Map<String, dynamic>))
        .toList();
  }

  Future<CourseDetailsModel> getCourseDetails(String id) async {
    final response = await _api.get(
      CoursesEndpoints.details(id),
    ) as Map<String, dynamic>;

    return CourseDetailsModel.fromJson(
        response['data'] as Map<String, dynamic>);
  }
}
