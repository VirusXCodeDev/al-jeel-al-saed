class QuizModel {
  final String id;
  final String? title;
  final String? description;
  final String? type;
  final int? timeLimit; // minutes; null/0 = no limit
  final int questionCount;

  const QuizModel({
    required this.id,
    this.title,
    this.description,
    this.type,
    this.timeLimit,
    this.questionCount = 0,
  });

  factory QuizModel.fromJson(Map<String, dynamic> j) {
    final count = j['_count'] as Map<String, dynamic>?;
    return QuizModel(
      id: j['id'] as String,
      title: j['title'] as String?,
      description: j['description'] as String?,
      type: j['type'] as String?,
      timeLimit: (j['timeLimit'] as num?)?.toInt(),
      questionCount: (count?['questions'] as num?)?.toInt() ?? 0,
    );
  }

  bool get hasTimeLimit => timeLimit != null && timeLimit! > 0;
}
