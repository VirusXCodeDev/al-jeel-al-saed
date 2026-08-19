import 'chat_user_model.dart';

enum ChatRoomType { course, personal, parentTeacher, parentManager, adminManager, unknown }

ChatRoomType _parseRoomType(String? raw) {
  switch (raw) {
    case 'COURSE':
      return ChatRoomType.course;
    case 'PERSONAL':
      return ChatRoomType.personal;
    case 'PARENT_TEACHER':
      return ChatRoomType.parentTeacher;
    case 'PARENT_MANAGER':
      return ChatRoomType.parentManager;
    case 'ADMIN_MANAGER':
      return ChatRoomType.adminManager;
    default:
      return ChatRoomType.unknown;
  }
}

class ChatCoursePreview {
  final String id;
  final String title;
  final String? image;

  const ChatCoursePreview({required this.id, required this.title, this.image});

  factory ChatCoursePreview.fromJson(Map<String, dynamic> j) =>
      ChatCoursePreview(
        id: j['id'] as String? ?? '',
        title: j['title'] as String? ?? '',
        image: j['image'] as String?,
      );
}

class ChatMessagePreview {
  final String? content;
  final String? image;
  final String? audio;
  final DateTime? createdAt;

  const ChatMessagePreview({
    this.content,
    this.image,
    this.audio,
    this.createdAt,
  });

  factory ChatMessagePreview.fromJson(Map<String, dynamic> j) =>
      ChatMessagePreview(
        content: j['content'] as String?,
        image: j['image'] as String?,
        audio: j['audio'] as String?,
        createdAt: j['createdAt'] != null
            ? DateTime.tryParse(j['createdAt'] as String)
            : null,
      );

  String? get displayText {
    if (content != null && content!.isNotEmpty) return content;
    if (image != null) return '📷 صورة';
    if (audio != null) return '🎵 صوت';
    return null;
  }
}

class ChatRoomModel {
  final String id;
  final ChatRoomType type;
  final bool isClosed;
  final DateTime? closedAt;
  final DateTime createdAt;
  final DateTime? lastActivityAt;
  final bool isMuted;
  final DateTime? lastReadAt;
  final DateTime? otherMemberLastReadAt;
  final int unreadCount;
  final ChatUserModel? teacher;
  final ChatUserModel? student;
  final ChatCoursePreview? course;
  final ChatMessagePreview? latestMessage;

  const ChatRoomModel({
    required this.id,
    required this.type,
    this.isClosed = false,
    this.closedAt,
    required this.createdAt,
    this.lastActivityAt,
    this.isMuted = false,
    this.lastReadAt,
    this.otherMemberLastReadAt,
    this.unreadCount = 0,
    this.teacher,
    this.student,
    this.course,
    this.latestMessage,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> j) {
    final msgs = j['messages'] as List<dynamic>?;
    final firstMsg = msgs != null && msgs.isNotEmpty
        ? ChatMessagePreview.fromJson(msgs.first as Map<String, dynamic>)
        : null;

    return ChatRoomModel(
      id: j['id'] as String? ?? '',
      type: _parseRoomType(j['type'] as String?),
      isClosed: j['isClosed'] as bool? ?? false,
      closedAt: j['closedAt'] != null
          ? DateTime.tryParse(j['closedAt'] as String)
          : null,
      createdAt: j['createdAt'] != null
          ? DateTime.tryParse(j['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      lastActivityAt: j['lastActivityAt'] != null
          ? DateTime.tryParse(j['lastActivityAt'] as String)
          : null,
      isMuted: j['isMuted'] as bool? ?? false,
      lastReadAt: j['lastReadAt'] != null
          ? DateTime.tryParse(j['lastReadAt'] as String)
          : null,
      otherMemberLastReadAt: j['otherMemberLastReadAt'] != null
          ? DateTime.tryParse(j['otherMemberLastReadAt'] as String)
          : null,
      unreadCount: (j['unreadCount'] as num?)?.toInt() ?? 0,
      teacher: j['teacher'] != null
          ? ChatUserModel.fromJson(j['teacher'] as Map<String, dynamic>)
          : null,
      student: j['student'] != null
          ? ChatUserModel.fromJson(j['student'] as Map<String, dynamic>)
          : null,
      course: j['course'] != null
          ? ChatCoursePreview.fromJson(j['course'] as Map<String, dynamic>)
          : null,
      latestMessage: firstMsg,
    );
  }

  ChatRoomModel copyWith({
    bool? isMuted,
    int? unreadCount,
    bool? isClosed,
    ChatMessagePreview? latestMessage,
    DateTime? lastActivityAt,
    DateTime? otherMemberLastReadAt,
  }) =>
      ChatRoomModel(
        id: id,
        type: type,
        isClosed: isClosed ?? this.isClosed,
        closedAt: closedAt,
        createdAt: createdAt,
        lastActivityAt: lastActivityAt ?? this.lastActivityAt,
        isMuted: isMuted ?? this.isMuted,
        lastReadAt: lastReadAt,
        otherMemberLastReadAt:
            otherMemberLastReadAt ?? this.otherMemberLastReadAt,
        unreadCount: unreadCount ?? this.unreadCount,
        teacher: teacher,
        student: student,
        course: course,
        latestMessage: latestMessage ?? this.latestMessage,
      );
}
