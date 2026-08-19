import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/data/models/course_model.dart';
import 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  final CoursesRemoteDatasource _datasource;
  String? _selectedCategoryId;

  CoursesCubit(this._datasource) : super(CoursesInitial());

  Future<void> fetchCourses({
    int page = 1,
    int limit = 10,
    String? search,
    String? sort,
    String? levelId,
    String? term,
    String? type,
    bool? isFree,
  }) async {
    if (page == 1) {
      emit(CoursesLoading());
    } else {
      final current = state;
      if (current is CoursesLoaded) {
        emit(current.copyWith(isLoadingMore: true));
      }
    }

    try {
      final result = await _datasource.getCourses(
        page: page,
        limit: limit,
        search: search,
        sort: sort,
        levelId: levelId,
        categoryId: _selectedCategoryId,
        term: term,
        type: type,
        isFree: isFree,
      );

      final existing = (state is CoursesLoaded && page > 1)
          ? (state as CoursesLoaded).courses
          : <CourseModel>[];

      emit(CoursesLoaded(
        courses: [...existing, ...result.items],
        currentPage: result.page,
        totalPages: result.totalPages,
        selectedCategoryId: _selectedCategoryId,
      ));
    } catch (e) {
      emit(CoursesError(ApiError.messageFrom(e)));
    }
  }

  Future<void> selectCategory(String? categoryId) async {
    _selectedCategoryId = categoryId;
    await fetchCourses(page: 1);
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! CoursesLoaded || !current.hasMore || current.isLoadingMore) {
      return;
    }
    await fetchCourses(page: current.currentPage + 1);
  }
}
