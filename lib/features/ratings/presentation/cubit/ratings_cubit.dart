import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/ratings/data/datasources/ratings_datasource.dart';
import 'package:app/features/ratings/data/models/rating_model.dart';
import 'ratings_state.dart';

class RatingsCubit extends Cubit<RatingsState> {
  final RatingsDatasource _ds;

  RatingsCubit(this._ds) : super(RatingsInitial());

  Future<void> load(String courseId, {bool canRate = true}) async {
    emit(RatingsLoading());
    try {
      final results = await Future.wait([
        _ds.getDistribution(courseId),
        canRate
            ? _ds.getMyRating(courseId)
            : Future<RatingModel?>.value(null),
        _ds.getRatings(courseId),
      ]);
      final distribution = results[0] as RatingDistributionModel;
      final myRating = results[1] as RatingModel?;
      final page = results[2] as ({List<RatingModel> items, String? nextCursor});
      emit(RatingsLoaded(
        distribution: distribution,
        items: page.items,
        myRating: myRating,
        nextCursor: page.nextCursor,
      ));
    } catch (e) {
      emit(RatingsError(ApiError.messageFrom(e)));
    }
  }

  Future<void> loadMore(String courseId) async {
    final current = state;
    if (current is! RatingsLoaded || current.nextCursor == null) return;
    try {
      final page = await _ds.getRatings(courseId, cursor: current.nextCursor);
      emit(current.copyWith(
        items: [...current.items, ...page.items],
        nextCursor: page.nextCursor,
      ));
    } catch (_) {
      // Silently ignore load-more errors — list stays as-is
    }
  }

  Future<void> submit(String courseId, int rating, String? review) async {
    final current = state;
    if (current is! RatingsLoaded) return;
    emit(current.copyWith(submitting: true));
    try {
      final updated = await _ds.upsertRating(courseId, rating, review: review);
      // Refresh distribution then re-emit
      final dist = await _ds.getDistribution(courseId);
      final newItems = [
        updated,
        ...current.items.where((r) => r.userId != updated.userId),
      ];
      emit(current.copyWith(
        distribution: dist,
        items: newItems,
        myRating: updated,
        submitting: false,
      ));
    } catch (e) {
      emit(current.copyWith(submitting: false));
      rethrow;
    }
  }

  Future<void> deleteRating(String courseId) async {
    final current = state;
    if (current is! RatingsLoaded) return;
    final removedUserId = current.myRating?.userId;
    emit(current.copyWith(deleting: true));
    try {
      await _ds.deleteRating(courseId);
      final dist = await _ds.getDistribution(courseId);
      emit(current.copyWith(
        distribution: dist,
        items: removedUserId != null
            ? current.items.where((r) => r.userId != removedUserId).toList()
            : current.items,
        myRating: null,
        deleting: false,
      ));
    } catch (e) {
      emit(current.copyWith(deleting: false));
      rethrow;
    }
  }
}
