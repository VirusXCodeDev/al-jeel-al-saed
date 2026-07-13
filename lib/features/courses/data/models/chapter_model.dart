class LessonModel {
  final String id;
  final String title;
  final int duration;
  final bool isFree;
  final String? quizId;

  LessonModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.isFree,
    this.quizId,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as int? ?? 0,
      isFree: json['isFree'] as bool? ?? false,
      quizId: (json['quiz'] as Map<String, dynamic>?)?['id'] as String?,
    );
  }

  String get formattedDuration {
    if (duration <= 0) return '--:--';
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

class ChapterModel {
  final String id;
  final String title;
  final String courseId;
  final String? quizId;
  final int duration;
  final List<LessonModel> lessons;

  ChapterModel({
    required this.id,
    required this.title,
    required this.courseId,
    this.quizId,
    required this.duration,
    required this.lessons,
  });

  factory ChapterModel.fromJson(Map<String, dynamic> json) {
    return ChapterModel(
      id: json['id'] as String,
      title: json['title'] as String,
      courseId: json['courseId'] as String,
      quizId: json['quizId'] as String?,
      duration: json['duration'] as int? ?? 0,
      lessons: (json['lessons'] as List<dynamic>? ?? [])
          .map((l) => LessonModel.fromJson(l as Map<String, dynamic>))
          .toList(),
    );
  }

  int get lessonCount => lessons.length;

  String get formattedDuration {
    if (duration <= 0) return '';
    final hours = duration ~/ 3600;
    final minutes = (duration % 3600) ~/ 60;
    if (hours > 0) return '$hoursس $minutesد';
    return '$minutesد';
  }
}

class ChaptersPage {
  final List<ChapterModel> items;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  ChaptersPage({
    required this.items,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory ChaptersPage.fromJson(Map<String, dynamic> json) {
    return ChaptersPage(
      items: (json['items'] as List<dynamic>)
          .map((c) => ChapterModel.fromJson(c as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      limit: json['limit'] as int? ?? 10,
      totalPages: json['totalPages'] as int? ?? 1,
    );
  }
}
