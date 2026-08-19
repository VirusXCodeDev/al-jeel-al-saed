import 'package:app/features/quizzes/data/models/question_model.dart';
import 'package:app/features/quizzes/data/models/quiz_attempt_model.dart';
import 'package:app/features/quizzes/data/models/quiz_model.dart';

sealed class QuizState {}

class QuizInitial extends QuizState {}

class QuizLoadingMeta extends QuizState {}

class QuizMetaLoaded extends QuizState {
  final QuizModel quiz;
  QuizMetaLoaded(this.quiz);
}

class QuizLoadingQuestions extends QuizState {
  final QuizModel quiz;
  QuizLoadingQuestions(this.quiz);
}

class QuizInProgress extends QuizState {
  final QuizModel quiz;
  final List<QuestionModel> questions;
  final int currentIndex;
  final int? secondsLeft; // null = no timer

  // answers map: questionId → selectedAnswerIds or numericAnswer string
  final Map<String, List<String>> mcqAnswers; // question id → answer ids
  final Map<String, String> numericAnswers;    // question id → string value

  QuizInProgress({
    required this.quiz,
    required this.questions,
    required this.currentIndex,
    this.secondsLeft,
    required this.mcqAnswers,
    required this.numericAnswers,
  });

  QuestionModel get currentQuestion => questions[currentIndex];
  bool get isFirst => currentIndex == 0;
  bool get isLast => currentIndex == questions.length - 1;

  List<String> answersFor(String questionId) =>
      mcqAnswers[questionId] ?? const [];
  String numericFor(String questionId) => numericAnswers[questionId] ?? '';

  QuizInProgress copyWith({
    int? currentIndex,
    int? secondsLeft,
    bool clearTimer = false,
    Map<String, List<String>>? mcqAnswers,
    Map<String, String>? numericAnswers,
  }) =>
      QuizInProgress(
        quiz: quiz,
        questions: questions,
        currentIndex: currentIndex ?? this.currentIndex,
        secondsLeft: clearTimer ? null : (secondsLeft ?? this.secondsLeft),
        mcqAnswers: mcqAnswers ?? this.mcqAnswers,
        numericAnswers: numericAnswers ?? this.numericAnswers,
      );
}

class QuizSubmitting extends QuizState {
  final QuizModel quiz;
  final List<QuestionModel> questions;
  QuizSubmitting(this.quiz, this.questions);
}

class QuizResult extends QuizState {
  final QuizModel quiz;
  final List<QuestionModel> questions;
  final QuizAttemptModel attempt;
  final Map<String, List<String>> mcqAnswers;
  final Map<String, String> numericAnswers;

  QuizResult(
    this.quiz,
    this.questions,
    this.attempt, {
    this.mcqAnswers = const {},
    this.numericAnswers = const {},
  });
}

class QuizError extends QuizState {
  final String message;
  QuizError(this.message);
}
