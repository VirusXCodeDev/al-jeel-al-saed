import 'chat_user_model.dart';

enum ChatMessageType { text, image, audio, pdf }

ChatMessageType _parseType(String? raw) {
  switch (raw?.toUpperCase()) {
    case 'IMAGE':
      return ChatMessageType.image;
    case 'AUDIO':
      return ChatMessageType.audio;
    case 'PDF':
      return ChatMessageType.pdf;
    default:
      return ChatMessageType.text;
  }
}

class ChatReplyModel {
  final String id;
  final String? content;
  final ChatMessageType type;
  final String? fileName;
  final String? senderName;
  final String? mediaUrl;

  const ChatReplyModel({
    required this.id,
    this.content,
    this.type = ChatMessageType.text,
    this.fileName,
    this.senderName,
    this.mediaUrl,
  });

  factory ChatReplyModel.fromJson(Map<String, dynamic> j) {
    final sender = j['sender'] as Map<String, dynamic>?;
    final rawMediaUrl = j['mediaUrl'] as String?;
    final legacyImage = j['image'] as String?;
    return ChatReplyModel(
      id: j['id'] as String? ?? '',
      content: j['content'] as String?,
      type: _parseType(j['type'] as String?),
      fileName: j['fileName'] as String?,
      senderName: sender?['name'] as String?,
      mediaUrl: rawMediaUrl ?? legacyImage,
    );
  }
}

class ChatReactionModel {
  final String emoji;
  final String userId;
  final String? userName;
  final String? userImage;

  const ChatReactionModel({
    required this.emoji,
    required this.userId,
    this.userName,
    this.userImage,
  });

  factory ChatReactionModel.fromJson(Map<String, dynamic> j) {
    final user = j['user'] as Map<String, dynamic>?;
    return ChatReactionModel(
      emoji: j['emoji'] as String? ?? '',
      userId: j['userId'] as String? ?? '',
      userName: user?['name'] as String?,
      userImage: user?['image'] as String?,
    );
  }
}

class ChatMessageModel {
  final String id;
  final String? clientMessageId;
  final ChatMessageType type;
  final String? content;
  final String? mediaUrl;
  final String? mediaKey;
  final String? fileName;
  final int? fileSize;
  final int? duration;
  final ChatUserModel? sender;
  final String? replyToId;
  final ChatReplyModel? replyTo;
  final List<ChatReactionModel> reactions;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPending;
  final bool hasFailed;

  const ChatMessageModel({
    required this.id,
    this.clientMessageId,
    this.type = ChatMessageType.text,
    this.content,
    this.mediaUrl,
    this.mediaKey,
    this.fileName,
    this.fileSize,
    this.duration,
    this.sender,
    this.replyToId,
    this.replyTo,
    this.reactions = const [],
    required this.createdAt,
    required this.updatedAt,
    this.isPending = false,
    this.hasFailed = false,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> j) {
    final rawMediaUrl = j['mediaUrl'] as String?;
    final legacyImage = j['image'] as String?;
    final legacyAudio = j['audio'] as String?;
    final effectiveMediaUrl = rawMediaUrl ?? legacyImage ?? legacyAudio;

    final replyRaw = j['replyTo'] as Map<String, dynamic>?;
    final reactionsRaw = j['reactions'] as List<dynamic>?;

    return ChatMessageModel(
      id: j['id'] as String? ?? '',
      clientMessageId: j['clientMessageId'] as String?,
      type: _parseType(j['type'] as String?),
      content: j['content'] as String?,
      mediaUrl: effectiveMediaUrl,
      mediaKey: j['mediaKey'] as String?,
      fileName: j['fileName'] as String?,
      fileSize: (j['fileSize'] as num?)?.toInt(),
      duration: (j['duration'] as num?)?.toInt(),
      sender: j['sender'] != null
          ? ChatUserModel.fromJson(j['sender'] as Map<String, dynamic>)
          : null,
      replyToId: j['replyToId'] as String?,
      replyTo: replyRaw != null ? ChatReplyModel.fromJson(replyRaw) : null,
      reactions: reactionsRaw
              ?.map((r) =>
                  ChatReactionModel.fromJson(r as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: j['createdAt'] != null
          ? DateTime.tryParse(j['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: j['updatedAt'] != null
          ? DateTime.tryParse(j['updatedAt'] as String) ?? DateTime.now()
          : j['createdAt'] != null
              ? DateTime.tryParse(j['createdAt'] as String) ?? DateTime.now()
              : DateTime.now(),
    );
  }

  ChatMessageModel copyWith({
    String? id,
    String? mediaUrl,
    List<ChatReactionModel>? reactions,
    bool? isPending,
    bool? hasFailed,
    String? content,
  }) =>
      ChatMessageModel(
        id: id ?? this.id,
        clientMessageId: clientMessageId,
        type: type,
        content: content ?? this.content,
        mediaUrl: mediaUrl ?? this.mediaUrl,
        mediaKey: mediaKey,
        fileName: fileName,
        fileSize: fileSize,
        duration: duration,
        sender: sender,
        replyToId: replyToId,
        replyTo: replyTo,
        reactions: reactions ?? this.reactions,
        createdAt: createdAt,
        updatedAt: updatedAt,
        isPending: isPending ?? this.isPending,
        hasFailed: hasFailed ?? this.hasFailed,
      );
}
