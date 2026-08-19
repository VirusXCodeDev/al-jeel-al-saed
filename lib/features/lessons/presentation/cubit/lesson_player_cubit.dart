import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/lessons/data/datasources/lessons_remote_datasource.dart';
import 'lesson_player_state.dart';

class LessonPlayerCubit extends Cubit<LessonPlayerState> {
  final LessonsRemoteDatasource _ds;

  // Flat ordered list of lesson IDs for the current chapter/course
  final List<String> lessonIds;
  final String chapterTitle;

  int _currentIndex;

  LessonPlayerCubit(
    this._ds, {
    required this.lessonIds,
    required this.chapterTitle,
    required int initialIndex,
  })  : _currentIndex = initialIndex,
        super(LessonPlayerInitial());

  String get currentLessonId => lessonIds[_currentIndex];

  Future<void> loadLesson() async {
    emit(LessonPlayerLoading());
    try {
      final lesson = await _ds.getLesson(currentLessonId);
      emit(LessonPlayerLoaded(
        lesson: lesson,
        chapterTitle: chapterTitle,
        lessonIndex: _currentIndex,
        totalLessons: lessonIds.length,
      ));
      // Mark as in-progress (not completed yet — completed on video finish)
    } catch (e) {
      emit(LessonPlayerError(ApiError.messageFrom(e)));
    }
  }

  Future<void> markCompleted() async {
    try {
      await _ds.markProgress(currentLessonId, completed: true);
    } catch (_) {}
  }

  Future<void> goNext() async {
    final s = state;
    if (s is LessonPlayerLoaded && s.hasNext) {
      _currentIndex++;
      await loadLesson();
    }
  }

  Future<void> goPrev() async {
    final s = state;
    if (s is LessonPlayerLoaded && s.hasPrev) {
      _currentIndex--;
      await loadLesson();
    }
  }
}
