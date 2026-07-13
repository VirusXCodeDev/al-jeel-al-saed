class CourseTeacher {
  final String id;
  final String? name;
  final String? image;

  const CourseTeacher({required this.id, this.name, this.image});

  factory CourseTeacher.fromJson(Map<String, dynamic> j) => CourseTeacher(
        id: j['id'] as String,
        name: j['name'] as String?,
        image: j['image'] as String?,
      );
}

class CourseLevel {
  final String id;
  final String? name;

  const CourseLevel({required this.id, this.name});

  factory CourseLevel.fromJson(Map<String, dynamic> j) => CourseLevel(
        id: j['id'] as String,
        name: j['name'] as String?,
      );
}

class CourseModel {
  final String id;
  final String? slug;
  final String title;
  final String? image;
  final int price;
  final bool isFree;
  final String? smallDescription;
  final String? term;
  final String? type;
  final CourseTeacher? teacher;
  final CourseLevel? level;
  final double ratingAvg;
  final int ratingCount;
  final int studentCount;
  final int chapterCount;
  final bool hasAccess;

  const CourseModel({
    required this.id,
    this.slug,
    required this.title,
    this.image,
    required this.price,
    required this.isFree,
    this.smallDescription,
    this.term,
    this.type,
    this.teacher,
    this.level,
    required this.ratingAvg,
    required this.ratingCount,
    required this.studentCount,
    required this.chapterCount,
    required this.hasAccess,
  });

  factory CourseModel.fromJson(Map<String, dynamic> j) {
    final count = j['_count'] as Map<String, dynamic>?;
    return CourseModel(
      id: j['id'] as String,
      slug: j['slug'] as String?,
      title: j['title'] as String,
      image: j['image'] as String?,
      price: (j['price'] as num?)?.toInt() ?? 0,
      isFree: j['isFree'] as bool? ?? false,
      smallDescription: j['smallDescription'] as String?,
      term: j['term'] as String?,
      type: j['type'] as String?,
      teacher: j['teacher'] != null
          ? CourseTeacher.fromJson(j['teacher'] as Map<String, dynamic>)
          : null,
      level: j['level'] != null
          ? CourseLevel.fromJson(j['level'] as Map<String, dynamic>)
          : null,
      ratingAvg: (j['ratingAvg'] as num?)?.toDouble() ?? 0.0,
      ratingCount: (j['ratingCount'] as num?)?.toInt() ?? 0,
      studentCount: (count?['accesses'] as num?)?.toInt() ?? 0,
      chapterCount: (count?['chapters'] as num?)?.toInt() ?? 0,
      hasAccess: j['hasAccess'] as bool? ?? false,
    );
  }
}

class CoursesPage {
  final List<CourseModel> items;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  const CoursesPage({
    required this.items,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory CoursesPage.fromJson(Map<String, dynamic> j) => CoursesPage(
        items: (j['items'] as List<dynamic>)
            .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (j['total'] as num).toInt(),
        page: (j['page'] as num).toInt(),
        limit: (j['limit'] as num).toInt(),
        totalPages: (j['totalPages'] as num).toInt(),
      );
}
