class QuizSummary {
  final String id;
  final int questionCount;

  QuizSummary({required this.id, required this.questionCount});

  factory QuizSummary.fromJson(Map<String, dynamic> json) {
    return QuizSummary(
      id: json['id'] as String,
      questionCount:
          ((json['_count'] as Map<String, dynamic>?)?['questions'] as int?) ??
              0,
    );
  }
}

class LessonDetailModel {
  final String id;
  final String title;
  final String? description;
  final String? video;
  final String? pdfLink;
  final String? thumbnail;
  final bool isFree;
  final int duration;
  final String? videoUrl;
  final int position;
  final String? chapterId;
  final QuizSummary? quiz;

  LessonDetailModel({
    required this.id,
    required this.title,
    this.description,
    this.video,
    this.pdfLink,
    this.thumbnail,
    required this.isFree,
    required this.duration,
    this.videoUrl,
    required this.position,
    this.chapterId,
    this.quiz,
  });

  factory LessonDetailModel.fromJson(Map<String, dynamic> json) {
    return LessonDetailModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      video: json['video'] as String?,
      pdfLink: json['pdfLink'] as String?,
      thumbnail: json['thumbnail'] as String?,
      isFree: json['isFree'] as bool? ?? false,
      duration: json['duration'] as int? ?? 0,
      videoUrl: json['videoUrl'] as String?,
      position: json['position'] as int? ?? 0,
      chapterId: json['chapterId'] as String?,
      quiz: json['quiz'] != null
          ? QuizSummary.fromJson(json['quiz'] as Map<String, dynamic>)
          : null,
    );
  }

  String get formattedDuration {
    if (duration <= 0) return '--:--';
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
