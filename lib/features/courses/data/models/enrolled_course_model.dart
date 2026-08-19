class EnrolledCourseModel {
  final String accessId;
  final String courseId;
  final String courseTitle;
  final String? courseImage;
  final String? teacherName;
  final int totalLessons;
  final int completedLessons;
  final double progressPercent;
  final bool isActive;

  const EnrolledCourseModel({
    required this.accessId,
    required this.courseId,
    required this.courseTitle,
    this.courseImage,
    this.teacherName,
    required this.totalLessons,
    required this.completedLessons,
    required this.progressPercent,
    required this.isActive,
  });

  factory EnrolledCourseModel.fromJson(Map<String, dynamic> j) =>
      EnrolledCourseModel(
        accessId: j['accessId'] as String? ?? '',
        courseId: j['courseId'] as String? ?? '',
        courseTitle: j['courseTitle'] as String? ?? '',
        courseImage: j['courseImage'] as String?,
        teacherName: j['teacherName'] as String?,
        totalLessons: (j['totalLessons'] as num?)?.toInt() ?? 0,
        completedLessons: (j['completedLessons'] as num?)?.toInt() ?? 0,
        progressPercent:
            (j['progressPercent'] as num?)?.toDouble() ?? 0.0,
        isActive: j['isActive'] as bool? ?? false,
      );
}
