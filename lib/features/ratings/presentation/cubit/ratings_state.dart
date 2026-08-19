import 'package:app/features/ratings/data/models/rating_model.dart';

sealed class RatingsState {}

final class RatingsInitial extends RatingsState {}

final class RatingsLoading extends RatingsState {}

final class RatingsLoaded extends RatingsState {
  final RatingDistributionModel distribution;
  final List<RatingModel> items;
  final RatingModel? myRating;
  final String? nextCursor;
  final bool submitting;
  final bool deleting;

  RatingsLoaded({
    required this.distribution,
    required this.items,
    this.myRating,
    this.nextCursor,
    this.submitting = false,
    this.deleting = false,
  });

  RatingsLoaded copyWith({
    RatingDistributionModel? distribution,
    List<RatingModel>? items,
    Object? myRating = _sentinel,
    Object? nextCursor = _sentinel,
    bool? submitting,
    bool? deleting,
  }) {
    return RatingsLoaded(
      distribution: distribution ?? this.distribution,
      items: items ?? this.items,
      myRating:
          myRating == _sentinel ? this.myRating : myRating as RatingModel?,
      nextCursor:
          nextCursor == _sentinel ? this.nextCursor : nextCursor as String?,
      submitting: submitting ?? this.submitting,
      deleting: deleting ?? this.deleting,
    );
  }
}

final class RatingsError extends RatingsState {
  final String message;
  RatingsError(this.message);
}

// Sentinel so copyWith can distinguish "not passed" from explicit null
const _sentinel = Object();
