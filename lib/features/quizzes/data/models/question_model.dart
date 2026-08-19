class AnswerModel {
  final String id;
  final String text;

  const AnswerModel({required this.id, required this.text});

  factory AnswerModel.fromJson(Map<String, dynamic> j) => AnswerModel(
        id: j['id'] as String? ?? '',
        text: j['text'] as String? ?? '',
      );
}

class QuestionModel {
  final String id;
  final String text;
  final String type; // MCQ | TRUE_FALSE | MENTAL_MATH
  final int points;
  final int position;
  final String? image;
  final List<AnswerModel> answers;

  // Populated after submission
  bool? isCorrect;
  int? awardedPoints;

  QuestionModel({
    required this.id,
    required this.text,
    required this.type,
    required this.points,
    required this.position,
    this.image,
    required this.answers,
    this.isCorrect,
    this.awardedPoints,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> j) => QuestionModel(
        id: j['id'] as String? ?? '',
        text: j['text'] as String? ?? '',
        type: j['type'] as String? ?? 'MCQ',
        points: (j['points'] as num?)?.toInt() ?? 1,
        position: (j['position'] as num?)?.toInt() ?? 0,
        image: j['image'] as String?,
        answers: (j['answers'] as List<dynamic>? ?? [])
            .map((a) => AnswerModel.fromJson(a as Map<String, dynamic>))
            .toList(),
      );

  bool get isMentalMath => type == 'MENTAL_MATH';
  bool get isMCQ => type == 'MCQ' || type == 'TRUE_FALSE';

  static const List<String> _labels = ['أ', 'ب', 'ج', 'د'];
  String labelFor(int index) =>
      index < _labels.length ? _labels[index] : '${index + 1}';
}
