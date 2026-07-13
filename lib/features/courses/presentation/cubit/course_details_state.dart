import 'package:app/features/courses/data/models/course_details_model.dart';

sealed class CourseDetailsState {}

final class CourseDetailsInitial extends CourseDetailsState {}

final class CourseDetailsLoading extends CourseDetailsState {}

final class CourseDetailsLoaded extends CourseDetailsState {
  final CourseDetailsModel course;
  CourseDetailsLoaded(this.course);
}

final class CourseDetailsError extends CourseDetailsState {
  final String message;
  CourseDetailsError(this.message);
}
