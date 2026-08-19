class ChatUserModel {
  final String id;
  final String? name;
  final String? image;
  final DateTime? lastSeenAt;

  const ChatUserModel({
    required this.id,
    this.name,
    this.image,
    this.lastSeenAt,
  });

  factory ChatUserModel.fromJson(Map<String, dynamic> j) => ChatUserModel(
        id: j['id'] as String? ?? '',
        name: j['name'] as String?,
        image: j['image'] as String?,
        lastSeenAt: j['lastSeenAt'] != null
            ? DateTime.tryParse(j['lastSeenAt'] as String)
            : null,
      );

  ChatUserModel copyWith({bool? isOnline, DateTime? lastSeenAt}) =>
      ChatUserModel(
        id: id,
        name: name,
        image: image,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      );
}
