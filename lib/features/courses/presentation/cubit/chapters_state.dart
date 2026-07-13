import 'package:app/features/courses/data/models/chapter_model.dart';
import 'package:app/features/courses/data/models/lesson_detail_model.dart';

sealed class ChaptersState {}

final class ChaptersInitial extends ChaptersState {}

final class ChaptersLoading extends ChaptersState {}

final class ChaptersLoaded extends ChaptersState {
  final List<ChapterModel> chapters;
  final Map<String, ChapterLessonsState> lessonsState;

  ChaptersLoaded(this.chapters, {this.lessonsState = const {}});

  ChaptersLoaded copyWith({
    List<ChapterModel>? chapters,
    Map<String, ChapterLessonsState>? lessonsState,
  }) =>
      ChaptersLoaded(
        chapters ?? this.chapters,
        lessonsState: lessonsState ?? this.lessonsState,
      );
}

final class ChaptersError extends ChaptersState {
  final String message;
  ChaptersError(this.message);
}

// ── Per-chapter lesson states ─────────────────────────────────────────────────

sealed class ChapterLessonsState {}

final class ChapterLessonsIdle extends ChapterLessonsState {}

final class ChapterLessonsLoading extends ChapterLessonsState {}

final class ChapterLessonsLoaded extends ChapterLessonsState {
  final List<LessonDetailModel> lessons;
  ChapterLessonsLoaded(this.lessons);
}

final class ChapterLessonsError extends ChapterLessonsState {
  final String message;
  ChapterLessonsError(this.message);
}
