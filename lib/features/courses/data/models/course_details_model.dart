import 'course_model.dart';

class CourseDetailsTeacher {
  final String id;
  final String? name;
  final String? email;
  final String? image;
  final String? bio;
  final List<String> credentials;

  const CourseDetailsTeacher({
    required this.id,
    this.name,
    this.email,
    this.image,
    this.bio,
    this.credentials = const [],
  });

  factory CourseDetailsTeacher.fromJson(Map<String, dynamic> j) =>
      CourseDetailsTeacher(
        id: j['id'] as String,
        name: j['name'] as String?,
        email: j['email'] as String?,
        image: j['image'] as String?,
        bio: j['bio'] as String?,
        credentials: (j['credentials'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
      );
}

class CourseDetailsModel {
  final String id;
  final String? slug;
  final String title;
  final String? image;
  final String? introVideo;
  final String? pdf;
  final int price;
  final bool isFree;
  final String? smallDescription;
  final String? description;
  final String? term;
  final String? type;
  final CourseDetailsTeacher? teacher;
  final CourseLevel? level;
  final double ratingAvg;
  final int ratingCount;
  final int totalDuration; // seconds
  final int studentCount;
  final int chapterCount;
  final List<String> whatYouWillLearn;
  final List<String> includes;
  final bool hasAccess;
  final String? accessReason;
  final double progressPercent; // 0–100
  final String? quizId;

  const CourseDetailsModel({
    required this.id,
    this.slug,
    required this.title,
    this.image,
    this.introVideo,
    this.pdf,
    required this.price,
    required this.isFree,
    this.smallDescription,
    this.description,
    this.term,
    this.type,
    this.teacher,
    this.level,
    required this.ratingAvg,
    required this.ratingCount,
    required this.totalDuration,
    required this.studentCount,
    required this.chapterCount,
    this.whatYouWillLearn = const [],
    this.includes = const [],
    required this.hasAccess,
    this.accessReason,
    this.progressPercent = 0,
    this.quizId,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> j) {
    final count = j['_count'] as Map<String, dynamic>?;
    final haveAccess = j['haveAcess'] as Map<String, dynamic>?;
    final progress = j['progress'] as Map<String, dynamic>?;
    final quiz = j['quiz'] as Map<String, dynamic>?;

    return CourseDetailsModel(
      id: j['id'] as String,
      slug: j['slug'] as String?,
      title: j['title'] as String,
      image: j['image'] as String?,
      introVideo: j['introVideo'] as String?,
      pdf: j['pdf'] as String?,
      price: (j['price'] as num?)?.toInt() ?? 0,
      isFree: j['isFree'] as bool? ?? false,
      smallDescription: j['smallDescription'] as String?,
      description: j['description'] as String?,
      term: j['term'] as String?,
      type: j['type'] as String?,
      teacher: j['teacher'] != null
          ? CourseDetailsTeacher.fromJson(
              j['teacher'] as Map<String, dynamic>)
          : null,
      level: j['level'] != null
          ? CourseLevel.fromJson(j['level'] as Map<String, dynamic>)
          : null,
      ratingAvg: (j['ratingAvg'] as num?)?.toDouble() ?? 0.0,
      ratingCount: (j['ratingCount'] as num?)?.toInt() ?? 0,
      totalDuration: (j['totalDuration'] as num?)?.toInt() ?? 0,
      studentCount: (count?['accesses'] as num?)?.toInt() ?? 0,
      chapterCount: (count?['chapters'] as num?)?.toInt() ?? 0,
      whatYouWillLearn: (j['whatYouWillLearn'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      includes: (j['includes'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      hasAccess: haveAccess?['hasAccess'] as bool? ??
          j['hasAccess'] as bool? ??
          false,
      accessReason: haveAccess?['reason'] as String?,
      progressPercent:
          (progress?['progressPercent'] as num?)?.toDouble() ?? 0,
      quizId: quiz?['id'] as String?,
    );
  }

  CourseDetailsModel copyWith({
    bool? hasAccess,
    String? accessReason,
  }) {
    return CourseDetailsModel(
      id: id,
      slug: slug,
      title: title,
      image: image,
      introVideo: introVideo,
      pdf: pdf,
      price: price,
      isFree: isFree,
      smallDescription: smallDescription,
      description: description,
      term: term,
      type: type,
      teacher: teacher,
      level: level,
      ratingAvg: ratingAvg,
      ratingCount: ratingCount,
      totalDuration: totalDuration,
      studentCount: studentCount,
      chapterCount: chapterCount,
      whatYouWillLearn: whatYouWillLearn,
      includes: includes,
      hasAccess: hasAccess ?? this.hasAccess,
      accessReason: accessReason ?? this.accessReason,
      progressPercent: progressPercent,
      quizId: quizId,
    );
  }

  String get formattedDuration {
    if (totalDuration <= 0) return '';
    final hours = totalDuration ~/ 3600;
    final minutes = (totalDuration % 3600) ~/ 60;
    if (hours > 0) return '$hours ساعة ${minutes > 0 ? '$minutes دقيقة' : ''}'.trim();
    return '$minutes دقيقة';
  }

  String get formattedStudentCount {
    if (studentCount >= 1000) {
      return '${(studentCount / 1000).toStringAsFixed(1)}k';
    }
    return '$studentCount';
  }
}
