import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/features/quizzes/data/datasources/quiz_datasource.dart';
import 'package:app/features/quizzes/data/models/question_model.dart';
import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  final QuizDatasource _ds;
  Timer? _timer;

  QuizCubit(ApiService api)
      : _ds = QuizDatasource(api),
        super(QuizInitial());

  // ── Step 1: load metadata (for intro screen) ────────────────────────────────

  Future<void> loadMeta(String quizId) async {
    emit(QuizLoadingMeta());
    try {
      final quiz = await _ds.fetchMeta(quizId);
      emit(QuizMetaLoaded(quiz));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  // ── Step 2: fetch questions and start quiz ──────────────────────────────────

  Future<void> startQuiz() async {
    final meta = state;
    if (meta is! QuizMetaLoaded) return;
    emit(QuizLoadingQuestions(meta.quiz));
    try {
      final questions = await _ds.fetchQuestions(meta.quiz.id);
      if (questions.isEmpty) {
        emit(QuizError('لا توجد أسئلة في هذا الاختبار'));
        return;
      }
      final inProgress = QuizInProgress(
        quiz: meta.quiz,
        questions: questions,
        currentIndex: 0,
        secondsLeft:
            meta.quiz.hasTimeLimit ? meta.quiz.timeLimit! * 60 : null,
        mcqAnswers: const {},
        numericAnswers: const {},
      );
      emit(inProgress);
      if (meta.quiz.hasTimeLimit) _startTimer(inProgress);
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  // ── Navigation ──────────────────────────────────────────────────────────────

  void nextQuestion() {
    final s = state;
    if (s is! QuizInProgress) return;
    if (s.isLast) return;
    emit(s.copyWith(currentIndex: s.currentIndex + 1));
  }

  void prevQuestion() {
    final s = state;
    if (s is! QuizInProgress) return;
    if (s.isFirst) return;
    emit(s.copyWith(currentIndex: s.currentIndex - 1));
  }

  void goToQuestion(int index) {
    final s = state;
    if (s is! QuizInProgress) return;
    if (index < 0 || index >= s.questions.length) return;
    emit(s.copyWith(currentIndex: index));
  }

  // ── Answer selection ────────────────────────────────────────────────────────

  void selectAnswer(String questionId, String answerId) {
    final s = state;
    if (s is! QuizInProgress) return;
    final updated = Map<String, List<String>>.from(s.mcqAnswers);
    updated[questionId] = [answerId]; // single-select
    emit(s.copyWith(mcqAnswers: updated));
  }

  void setNumericAnswer(String questionId, String value) {
    final s = state;
    if (s is! QuizInProgress) return;
    final updated = Map<String, String>.from(s.numericAnswers);
    updated[questionId] = value;
    emit(s.copyWith(numericAnswers: updated));
  }

  // ── Submit ──────────────────────────────────────────────────────────────────

  Future<void> submitQuiz() async {
    final s = state;
    if (s is! QuizInProgress) return;
    _timer?.cancel();

    emit(QuizSubmitting(s.quiz, s.questions));

    final answers = _buildAnswerPayload(s);
    try {
      final attempt = await _ds.submitQuiz(
        quizId: s.quiz.id,
        answers: answers,
      );

      // annotate questions with per-question correctness from attempt
      final annotated = _annotateQuestions(s.questions, attempt.answers);
      emit(QuizResult(
        s.quiz,
        annotated,
        attempt,
        mcqAnswers: s.mcqAnswers,
        numericAnswers: s.numericAnswers,
      ));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  // ── Timer ───────────────────────────────────────────────────────────────────

  void _startTimer(QuizInProgress initial) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final s = state;
      if (s is! QuizInProgress) {
        _timer?.cancel();
        return;
      }
      if (s.secondsLeft == null) {
        _timer?.cancel();
        return;
      }
      final remaining = s.secondsLeft! - 1;
      if (remaining <= 0) {
        _timer?.cancel();
        submitQuiz();
      } else {
        emit(s.copyWith(secondsLeft: remaining));
      }
    });
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  List<Map<String, dynamic>> _buildAnswerPayload(QuizInProgress s) {
    return s.questions.map((q) {
      if (q.isMentalMath) {
        final val = s.numericAnswers[q.id];
        return {
          'questionId': q.id,
          'numericAnswer': val != null ? double.tryParse(val) : null,
        };
      } else {
        return {
          'questionId': q.id,
          'selectedAnswerIds': s.mcqAnswers[q.id] ?? [],
        };
      }
    }).toList();
  }

  List<QuestionModel> _annotateQuestions(
    List<QuestionModel> questions,
    List<dynamic> results,
  ) {
    final map = {for (final r in results) r.questionId: r};
    return questions.map((q) {
      final r = map[q.id];
      if (r != null) {
        q.isCorrect = r.isCorrect;
        q.awardedPoints = r.awardedPoints;
      }
      return q;
    }).toList();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
