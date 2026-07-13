import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'chapters_state.dart';

class ChaptersCubit extends Cubit<ChaptersState> {
  final CoursesRemoteDatasource _datasource;

  ChaptersCubit(this._datasource) : super(ChaptersInitial());

  Future<void> fetchChapters(String courseId) async {
    emit(ChaptersLoading());
    try {
      final first = await _datasource.getChapters(courseId: courseId, page: 1);
      var all = first.items;
      for (var p = 2; p <= first.totalPages; p++) {
        final next = await _datasource.getChapters(courseId: courseId, page: p);
        all = [...all, ...next.items];
      }
      emit(ChaptersLoaded(all));
    } catch (e) {
      emit(ChaptersError(ApiError.messageFrom(e)));
    }
  }

  Future<void> fetchLessonsForChapter(String chapterId) async {
    if (state is! ChaptersLoaded) return;
    final current = state as ChaptersLoaded;

    final existing = current.lessonsState[chapterId];
    if (existing is ChapterLessonsLoading || existing is ChapterLessonsLoaded) {
      return;
    }

    emit(current.copyWith(
      lessonsState: {...current.lessonsState, chapterId: ChapterLessonsLoading()},
    ));

    try {
      final lessons = await _datasource.getLessons(chapterId: chapterId);
      if (!isClosed && state is ChaptersLoaded) {
        final loaded = state as ChaptersLoaded;
        emit(loaded.copyWith(
          lessonsState: {
            ...loaded.lessonsState,
            chapterId: ChapterLessonsLoaded(lessons),
          },
        ));
      }
    } catch (e) {
      if (!isClosed && state is ChaptersLoaded) {
        final loaded = state as ChaptersLoaded;
        emit(loaded.copyWith(
          lessonsState: {
            ...loaded.lessonsState,
            chapterId: ChapterLessonsError(ApiError.messageFrom(e)),
          },
        ));
      }
    }
  }
}
