class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String type;
  final bool isRead;
  final String? entityType;
  final String? entityId;
  final Map<String, dynamic>? metadata;
  final String? audienceRole;
  final String? schoolId;
  final String createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    this.entityType,
    this.entityId,
    this.metadata,
    this.audienceRole,
    this.schoolId,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String? ?? '',
      isRead: json['isRead'] as bool? ?? false,
      entityType: json['entityType'] as String?,
      entityId: json['entityId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      audienceRole: json['audienceRole'] as String?,
      schoolId: json['schoolId'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
    );
  }

  NotificationModel copyWith({bool? isRead}) => NotificationModel(
        id: id,
        title: title,
        body: body,
        type: type,
        isRead: isRead ?? this.isRead,
        entityType: entityType,
        entityId: entityId,
        metadata: metadata,
        audienceRole: audienceRole,
        schoolId: schoolId,
        createdAt: createdAt,
      );

  String get timeAgo {
    try {
      final dt = DateTime.parse(createdAt).toLocal();
      final diff = DateTime.now().difference(dt);
      if (diff.inSeconds < 60) return 'الآن';
      if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
      if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
      if (diff.inDays < 7) return 'منذ ${diff.inDays} يوم';
      if (diff.inDays < 30) return 'منذ ${diff.inDays ~/ 7} أسبوع';
      return 'منذ ${diff.inDays ~/ 30} شهر';
    } catch (_) {
      return '';
    }
  }
}

class NotificationsPage {
  final List<NotificationModel> items;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  NotificationsPage({
    required this.items,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory NotificationsPage.fromJson(Map<String, dynamic> json) {
    return NotificationsPage(
      items: (json['items'] as List<dynamic>)
          .map((n) => NotificationModel.fromJson(n as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      limit: json['limit'] as int? ?? 10,
      totalPages: json['totalPages'] as int? ?? 1,
    );
  }
}
