class RatingModel {
  final String id;
  final String courseId;
  final String userId;
  final int rating;
  final String? review;
  final String createdAt;
  final String? userName;
  final String? userImage;

  const RatingModel({
    required this.id,
    required this.courseId,
    required this.userId,
    required this.rating,
    this.review,
    required this.createdAt,
    this.userName,
    this.userImage,
  });

  factory RatingModel.fromJson(Map<String, dynamic> j) {
    final user = j['user'] as Map<String, dynamic>?;
    return RatingModel(
      id: j['id'] as String? ?? '',
      courseId: j['courseId'] as String? ?? '',
      userId: j['userId'] as String? ?? '',
      rating: (j['rating'] as num?)?.toInt() ?? 1,
      review: j['review'] as String?,
      createdAt: j['createdAt'] as String? ?? '',
      userName: user?['name'] as String?,
      userImage: user?['image'] as String?,
    );
  }
}

class RatingDistributionModel {
  final double average;
  final int total;
  final Map<int, int> distribution;

  const RatingDistributionModel({
    required this.average,
    required this.total,
    required this.distribution,
  });

  factory RatingDistributionModel.fromJson(Map<String, dynamic> j) {
    final raw = j['distribution'] as Map<String, dynamic>? ?? {};
    final dist = <int, int>{};
    for (final e in raw.entries) {
      final key = int.tryParse(e.key);
      if (key != null) dist[key] = (e.value as num?)?.toInt() ?? 0;
    }
    return RatingDistributionModel(
      average: (j['average'] as num?)?.toDouble() ?? 0.0,
      total: (j['total'] as num?)?.toInt() ?? 0,
      distribution: dist,
    );
  }

  static const RatingDistributionModel empty = RatingDistributionModel(
    average: 0,
    total: 0,
    distribution: {},
  );
}
