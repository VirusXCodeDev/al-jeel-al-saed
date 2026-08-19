class LessonQuiz {
  final String id;
  final int questionCount;

  const LessonQuiz({required this.id, required this.questionCount});

  factory LessonQuiz.fromJson(Map<String, dynamic> j) => LessonQuiz(
        id: j['id'] as String,
        questionCount: (j['_count'] as Map<String, dynamic>?)?['questions'] as int? ?? 0,
      );
}

class LessonDetailsModel {
  final String id;
  final String title;
  final String? description;
  final String? videoUrl;
  final String? pdfLink;
  final String? thumbnail;
  final bool isFree;
  final int duration;
  final int position;
  final String? chapterId;
  final LessonQuiz? quiz;

  const LessonDetailsModel({
    required this.id,
    required this.title,
    this.description,
    this.videoUrl,
    this.pdfLink,
    this.thumbnail,
    required this.isFree,
    required this.duration,
    required this.position,
    this.chapterId,
    this.quiz,
  });

  factory LessonDetailsModel.fromJson(Map<String, dynamic> j) {
    final quizRaw = j['quiz'] as Map<String, dynamic>?;
    return LessonDetailsModel(
      id: j['id'] as String,
      title: j['title'] as String? ?? '',
      description: j['description'] as String?,
      videoUrl: j['videoUrl'] as String? ?? j['video'] as String?,
      pdfLink: j['pdfLink'] as String?,
      thumbnail: j['thumbnail'] as String?,
      isFree: j['isFree'] as bool? ?? false,
      duration: (j['duration'] as num?)?.toInt() ?? 0,
      position: (j['position'] as num?)?.toInt() ?? 0,
      chapterId: j['chapterId'] as String?,
      quiz: quizRaw != null ? LessonQuiz.fromJson(quizRaw) : null,
    );
  }

  String get formattedDuration {
    if (duration <= 0) return '0:00';
    final m = duration ~/ 60;
    final s = duration % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}
