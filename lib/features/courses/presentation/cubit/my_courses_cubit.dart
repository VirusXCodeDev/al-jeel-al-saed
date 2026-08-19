import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'my_courses_state.dart';

class MyCoursesCubit extends Cubit<MyCoursesState> {
  final CoursesRemoteDatasource _datasource;

  MyCoursesCubit(this._datasource) : super(MyCoursesInitial());

  Future<void> fetchMyCourses() async {
    emit(MyCoursesLoading());
    try {
      final courses = await _datasource.getEnrolledCourses();
      emit(MyCoursesLoaded(courses));
    } catch (e) {
      emit(MyCoursesError(ApiError.messageFrom(e)));
    }
  }
}
