class AttemptAnswerResult {
  final String questionId;
  final bool isCorrect;
  final int awardedPoints;

  const AttemptAnswerResult({
    required this.questionId,
    required this.isCorrect,
    required this.awardedPoints,
  });

  factory AttemptAnswerResult.fromJson(Map<String, dynamic> j) =>
      AttemptAnswerResult(
        questionId: j['questionId'] as String? ?? '',
        isCorrect: j['isCorrect'] as bool? ?? false,
        awardedPoints: (j['awardedPoints'] as num?)?.toInt() ?? 0,
      );
}

class QuizAttemptModel {
  final String id;
  final String quizId;
  final int score; // 0–100
  final int earnedPoints;
  final int totalPoints;
  final int totalQuestions;
  final int correctAnswers;
  final String status;
  final String createdAt;
  final List<AttemptAnswerResult> answers;

  const QuizAttemptModel({
    required this.id,
    required this.quizId,
    required this.score,
    required this.earnedPoints,
    required this.totalPoints,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.status,
    required this.createdAt,
    required this.answers,
  });

  int get wrongAnswers => totalQuestions - correctAnswers;
  bool get isPassed => score >= 60;
  bool get isGuest => id == 'guest-attempt';

  factory QuizAttemptModel.fromJson(Map<String, dynamic> j) {
    // API may wrap in { attempt: {...} } or return attempt directly
    final a = (j['attempt'] as Map<String, dynamic>?) ?? j;
    return QuizAttemptModel(
      id: a['id'] as String? ?? '',
      quizId: a['quizId'] as String? ?? '',
      score: (a['score'] as num?)?.toInt() ?? 0,
      earnedPoints: (a['earnedPoints'] as num?)?.toInt() ?? 0,
      totalPoints: (a['totalPoints'] as num?)?.toInt() ?? 0,
      totalQuestions: (a['totalQuestions'] as num?)?.toInt() ?? 0,
      correctAnswers: (a['correctAnswers'] as num?)?.toInt() ?? 0,
      status: a['status'] as String? ?? '',
      createdAt: a['createdAt'] as String? ?? '',
      answers: (a['answers'] as List<dynamic>? ?? [])
          .map((x) =>
              AttemptAnswerResult.fromJson(x as Map<String, dynamic>))
          .toList(),
    );
  }
}
