import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'course_details_state.dart';

class CourseDetailsCubit extends Cubit<CourseDetailsState> {
  final CoursesRemoteDatasource _datasource;

  CourseDetailsCubit(this._datasource) : super(CourseDetailsInitial());

  Future<void> fetchDetails(String id) async {
    emit(CourseDetailsLoading());
    try {
      final detailsFuture = _datasource.getCourseDetails(id);
      final accessFuture = _datasource.checkCourseAccess(id);
      final course = await detailsFuture;
      final access = await accessFuture;
      final hasAccess = course.hasAccess || access.hasAccess;
      emit(CourseDetailsLoaded(
        hasAccess == course.hasAccess
            ? course
            : course.copyWith(
                hasAccess: hasAccess,
                accessReason: access.reason ?? course.accessReason,
              ),
      ));
    } catch (e) {
      emit(CourseDetailsError(ApiError.messageFrom(e)));
    }
  }
}
