import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/rating_model.dart';

class RatingsDatasource {
  final ApiService _api;
  RatingsDatasource(this._api);

  Future<RatingDistributionModel> getDistribution(String courseId) async {
    final res = await _api.get(RatingsEndpoints.distribution(courseId))
        as Map<String, dynamic>;
    return RatingDistributionModel.fromJson(
        res['data'] as Map<String, dynamic>? ?? {});
  }

  Future<RatingModel?> getMyRating(String courseId) async {
    final res = await _api.get(RatingsEndpoints.me(courseId))
        as Map<String, dynamic>;
    final data = res['data'];
    if (data == null) return null;
    return RatingModel.fromJson(data as Map<String, dynamic>);
  }

  Future<({List<RatingModel> items, String? nextCursor})> getRatings(
    String courseId, {
    String? cursor,
    int limit = 20,
    String sort = 'newest',
  }) async {
    final res = await _api.get(
      RatingsEndpoints.list(courseId),
      queryParameters: {
        'limit': limit,
        'sort': sort,
        'cursor': ?cursor,
      },
    ) as Map<String, dynamic>;
    final data = res['data'] as Map<String, dynamic>? ?? {};
    final rawItems = data['items'] as List<dynamic>? ?? [];
    return (
      items: rawItems
          .map((e) => RatingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: data['nextCursor'] as String?,
    );
  }

  Future<RatingModel> upsertRating(
    String courseId,
    int rating, {
    String? review,
  }) async {
    final body = <String, dynamic>{'rating': rating};
    final trimmed = review?.trim();
    if (trimmed != null && trimmed.isNotEmpty) body['review'] = trimmed;

    final res = await _api.post(RatingsEndpoints.upsert(courseId), body)
        as Map<String, dynamic>;
    return RatingModel.fromJson(res['data'] as Map<String, dynamic>);
  }

  Future<void> deleteRating(String courseId) =>
      _api.delete(RatingsEndpoints.delete(courseId));
}
