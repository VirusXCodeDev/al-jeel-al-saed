import 'package:app/features/lessons/data/models/lesson_details_model.dart';

sealed class LessonPlayerState {}

class LessonPlayerInitial extends LessonPlayerState {}

class LessonPlayerLoading extends LessonPlayerState {}

class LessonPlayerLoaded extends LessonPlayerState {
  final LessonDetailsModel lesson;
  final String chapterTitle;
  final int lessonIndex;
  final int totalLessons;

  LessonPlayerLoaded({
    required this.lesson,
    required this.chapterTitle,
    required this.lessonIndex,
    required this.totalLessons,
  });

  bool get hasPrev => lessonIndex > 0;
  bool get hasNext => lessonIndex < totalLessons - 1;
}

class LessonPlayerError extends LessonPlayerState {
  final String message;
  LessonPlayerError(this.message);
}
