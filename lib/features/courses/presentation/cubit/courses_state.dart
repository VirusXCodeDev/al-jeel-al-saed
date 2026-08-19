import 'package:app/features/courses/data/models/course_model.dart';

sealed class CoursesState {}

final class CoursesInitial extends CoursesState {}

final class CoursesLoading extends CoursesState {}

final class CoursesLoaded extends CoursesState {
  final List<CourseModel> courses;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;
  final String? selectedCategoryId;

  CoursesLoaded({
    required this.courses,
    required this.currentPage,
    required this.totalPages,
    this.isLoadingMore = false,
    this.selectedCategoryId,
  });

  bool get hasMore => currentPage < totalPages;

  CoursesLoaded copyWith({
    List<CourseModel>? courses,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    Object? selectedCategoryId = _sentinel,
  }) =>
      CoursesLoaded(
        courses: courses ?? this.courses,
        currentPage: currentPage ?? this.currentPage,
        totalPages: totalPages ?? this.totalPages,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        selectedCategoryId: selectedCategoryId == _sentinel
            ? this.selectedCategoryId
            : selectedCategoryId as String?,
      );
}

const _sentinel = Object();

final class CoursesError extends CoursesState {
  final String message;
  CoursesError(this.message);
}
