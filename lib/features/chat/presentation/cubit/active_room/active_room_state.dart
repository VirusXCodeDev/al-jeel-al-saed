import 'package:app/features/chat/data/models/chat_message_model.dart';
import 'package:app/features/chat/data/models/chat_room_model.dart';

enum SocketStatus { disconnected, connecting, connected, error }

class ActiveRoomState {
  final ChatRoomModel? room;
  final List<ChatMessageModel> messages;
  final bool isLoadingHistory;
  final bool isLoadingMore;
  final String? nextCursor;
  final bool hasMoreHistory;
  final SocketStatus socketStatus;
  final Map<String, bool> presenceByUserId;
  final Map<String, DateTime?> lastSeenByUserId;
  final List<({String userId, String? userName, String? userImage})> typingUsers;
  final ChatMessageModel? replyTarget;
  final bool isSending;
  final String? errorMessage;
  final String? currentUserId;
  final bool isClosed;

  const ActiveRoomState({
    this.room,
    this.messages = const [],
    this.isLoadingHistory = false,
    this.isLoadingMore = false,
    this.nextCursor,
    this.hasMoreHistory = true,
    this.socketStatus = SocketStatus.disconnected,
    this.presenceByUserId = const {},
    this.lastSeenByUserId = const {},
    this.typingUsers = const [],
    this.replyTarget,
    this.isSending = false,
    this.errorMessage,
    this.currentUserId,
    this.isClosed = false,
  });

  ActiveRoomState copyWith({
    ChatRoomModel? room,
    List<ChatMessageModel>? messages,
    bool? isLoadingHistory,
    bool? isLoadingMore,
    String? nextCursor,
    bool? hasMoreHistory,
    SocketStatus? socketStatus,
    Map<String, bool>? presenceByUserId,
    Map<String, DateTime?>? lastSeenByUserId,
    List<({String userId, String? userName, String? userImage})>? typingUsers,
    ChatMessageModel? replyTarget,
    bool clearReplyTarget = false,
    bool? isSending,
    String? errorMessage,
    bool clearError = false,
    String? currentUserId,
    bool? isClosed,
  }) =>
      ActiveRoomState(
        room: room ?? this.room,
        messages: messages ?? this.messages,
        isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        nextCursor: nextCursor ?? this.nextCursor,
        hasMoreHistory: hasMoreHistory ?? this.hasMoreHistory,
        socketStatus: socketStatus ?? this.socketStatus,
        presenceByUserId: presenceByUserId ?? this.presenceByUserId,
        lastSeenByUserId: lastSeenByUserId ?? this.lastSeenByUserId,
        typingUsers: typingUsers ?? this.typingUsers,
        replyTarget: clearReplyTarget ? null : (replyTarget ?? this.replyTarget),
        isSending: isSending ?? this.isSending,
        errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
        currentUserId: currentUserId ?? this.currentUserId,
        isClosed: isClosed ?? this.isClosed,
      );
}
