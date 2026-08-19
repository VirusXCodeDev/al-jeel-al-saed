import 'package:app/features/courses/data/models/enrolled_course_model.dart';

sealed class MyCoursesState {}

final class MyCoursesInitial extends MyCoursesState {}

final class MyCoursesLoading extends MyCoursesState {}

final class MyCoursesLoaded extends MyCoursesState {
  final List<EnrolledCourseModel> courses;
  MyCoursesLoaded(this.courses);
}

final class MyCoursesError extends MyCoursesState {
  final String message;
  MyCoursesError(this.message);
}
