import 'dart:async';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/features/chat/data/datasources/chat_socket.dart';
import 'package:app/features/chat/data/models/chat_message_model.dart';
import 'package:app/features/chat/data/models/chat_room_model.dart';
import 'package:app/features/chat/data/models/chat_user_model.dart';
import 'package:app/features/chat/data/repositories/chat_repository.dart';
import 'active_room_state.dart';

class ActiveRoomCubit extends Cubit<ActiveRoomState> {
  final ChatRepository _repo;
  final String roomId;
  final ChatRoomModel initialRoom;

  late final ChatSocket _socket;
  StreamSubscription? _socketSub;
  Timer? _typingExpiry;

  ActiveRoomCubit(
    this._repo, {
    required this.roomId,
    required this.initialRoom,
  }) : super(ActiveRoomState(
          room: initialRoom,
          isClosed: initialRoom.isClosed,
        ));

  // ── Initialization ─────────────────────────────────────────────────────────

  Future<void> init() async {
    final userId = _resolveUserId();
    emit(state.copyWith(
      currentUserId: userId,
      isLoadingHistory: true,
      socketStatus: SocketStatus.connecting,
    ));

    await Future.wait([_loadHistory(), _connectSocket()]);
  }

  String? _resolveUserId() => CacheHelper.getUserData()?['id'] as String?;

  // ── History ────────────────────────────────────────────────────────────────

  Future<void> _loadHistory() async {
    try {
      final result = await _repo.getMessages(roomId, limit: 20);
      final ordered = result.messages.reversed.toList();
      emit(state.copyWith(
        messages: ordered,
        nextCursor: result.nextCursor,
        hasMoreHistory: result.nextCursor != null,
        isLoadingHistory: false,
        isClosed: result.room?.isClosed ?? state.isClosed,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoadingHistory: false,
        errorMessage: ApiError.messageFrom(e),
      ));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMoreHistory || state.nextCursor == null) {
      return;
    }
    emit(state.copyWith(isLoadingMore: true));
    try {
      final result =
          await _repo.getMessages(roomId, limit: 20, cursor: state.nextCursor);
      final older = result.messages.reversed.toList();
      emit(state.copyWith(
        messages: [...older, ...state.messages],
        nextCursor: result.nextCursor,
        hasMoreHistory: result.nextCursor != null,
        isLoadingMore: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoadingMore: false,
        errorMessage: ApiError.messageFrom(e),
      ));
    }
  }

  // ── WebSocket ──────────────────────────────────────────────────────────────

  Future<void> _connectSocket() async {
    _socket = _repo.createSocket();
    _socketSub = _socket.events.listen(_handleSocketEvent);
    await _socket.connect(roomId);
  }

  void _handleSocketEvent(ChatSocketEvent event) {
    switch (event) {
      case ChatSocketConnected():
        emit(state.copyWith(socketStatus: SocketStatus.connected));
        _socket.sendRead();
        _reconcileHistory();

      case ChatSocketMessageReceived(:final message):
        _upsertMessage(message);
        if (_isVisible) _socket.sendRead();

      case ChatSocketMessageUpdated(:final message):
        _replaceMessage(message);

      case ChatSocketMessageDeleted(:final messageId):
        emit(state.copyWith(
          messages: state.messages.where((m) => m.id != messageId).toList(),
        ));

      case ChatSocketTyping(:final userId, :final userName, :final userImage, :final isTyping):
        if (userId == state.currentUserId) break;
        _typingExpiry?.cancel();
        if (isTyping) {
          final updated = [
            ...state.typingUsers.where((t) => t.userId != userId),
            (userId: userId, userName: userName, userImage: userImage),
          ];
          emit(state.copyWith(typingUsers: updated));
          _typingExpiry = Timer(const Duration(seconds: 4), () {
            emit(state.copyWith(
              typingUsers:
                  state.typingUsers.where((t) => t.userId != userId).toList(),
            ));
          });
        } else {
          emit(state.copyWith(
            typingUsers:
                state.typingUsers.where((t) => t.userId != userId).toList(),
          ));
        }

      case ChatSocketPresenceSnapshot(:final users):
        final presence = {for (final u in users) u.userId: u.isOnline};
        final lastSeen = {
          for (final u in users) u.userId: u.lastSeenAt,
        };
        emit(state.copyWith(
          presenceByUserId: presence,
          lastSeenByUserId: lastSeen,
        ));

      case ChatSocketPresence(:final userId, :final isOnline, :final lastSeenAt):
        emit(state.copyWith(
          presenceByUserId: {...state.presenceByUserId, userId: isOnline},
          lastSeenByUserId: {...state.lastSeenByUserId, userId: lastSeenAt},
        ));

      case ChatSocketReadReceipt(:final userId, :final lastReadAt):
        if (userId == state.currentUserId) {
          emit(state.copyWith(
            room: state.room?.copyWith(unreadCount: 0),
          ));
        } else {
          emit(state.copyWith(
            room: state.room?.copyWith(otherMemberLastReadAt: lastReadAt),
          ));
        }

      case ChatSocketReactionUpdated(:final messageId, :final reactions):
        final updated = state.messages.map((m) {
          return m.id == messageId ? m.copyWith(reactions: reactions) : m;
        }).toList();
        emit(state.copyWith(messages: updated));

      case ChatSocketRoomReset():
        emit(state.copyWith(
          messages: [],
          nextCursor: null,
          hasMoreHistory: false,
        ));
        _loadHistory();

      case ChatSocketError(:final message):
        emit(state.copyWith(
          socketStatus: SocketStatus.error,
          errorMessage: message,
        ));

      case ChatSocketDisconnected():
        emit(state.copyWith(socketStatus: SocketStatus.disconnected));
    }
  }

  bool get _isVisible => true;

  Future<void> _reconcileHistory() async {
    try {
      final result = await _repo.getMessages(roomId, limit: 20);
      final fresh = result.messages.reversed.toList();
      final existing = Map.fromEntries(
        state.messages.map((m) => MapEntry(m.id, m)),
      );
      for (final m in fresh) {
        existing[m.id] = m;
      }
      final merged = existing.values.toList()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      emit(state.copyWith(
        messages: merged,
        nextCursor: result.nextCursor,
        hasMoreHistory: result.nextCursor != null,
      ));
    } catch (_) {}
  }

  // ── Message operations ─────────────────────────────────────────────────────

  void sendText(String content) {
    if (content.trim().isEmpty || state.isClosed) return;

    final clientId = _repo.newClientId();
    final optimistic = ChatMessageModel(
      id: clientId,
      clientMessageId: clientId,
      type: ChatMessageType.text,
      content: content.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isPending: true,
      sender: state.currentUserId != null
          ? ChatUserModel(id: state.currentUserId!)
          : null,
    );

    _addOptimistic(optimistic);
    _socket.sendText(
      clientMessageId: clientId,
      content: content.trim(),
      replyToId: state.replyTarget?.id,
    );
    emit(state.copyWith(clearReplyTarget: true));
  }

  Future<void> sendImage(File file, {String? caption}) async {
    if (state.isClosed) return;
    await _sendFile(file, fileKind: 'image', messageType: 'IMAGE', caption: caption);
  }

  Future<void> sendPdfHTTP(File file, {String? caption}) async {
    if (state.isClosed) return;
    emit(state.copyWith(isSending: true));
    try {
      final clientId = _repo.newClientId();
      final uploaded = await _repo.uploadFile(file, roomId, fileKind: 'pdf');
      final message = await _repo.sendMediaHTTP(
        roomId,
        clientMessageId: clientId,
        type: 'PDF',
        content: caption,
        mediaUrl: uploaded.cdnUrl,
        mediaKey: uploaded.fileKey,
        fileName: file.path.split('/').last,
        fileSize: uploaded.fileSize,
      );
      _upsertMessage(message);
    } catch (e) {
      emit(state.copyWith(errorMessage: ApiError.messageFrom(e)));
    } finally {
      emit(state.copyWith(isSending: false));
    }
  }

  Future<void> _sendFile(File file,
      {required String fileKind, required String messageType, String? caption}) async {
    emit(state.copyWith(isSending: true));
    try {
      final clientId = _repo.newClientId();
      final uploaded = await _repo.uploadFile(file, roomId, fileKind: fileKind);
      _socket.sendMedia(
        clientMessageId: clientId,
        messageType: messageType,
        mediaUrl: uploaded.cdnUrl,
        mediaKey: uploaded.fileKey,
        fileName: file.path.split('/').last,
        fileSize: uploaded.fileSize,
        content: caption,
      );
    } catch (e) {
      emit(state.copyWith(
        isSending: false,
        errorMessage: ApiError.messageFrom(e),
      ));
    } finally {
      emit(state.copyWith(isSending: false));
    }
  }

  Future<void> editMessage(ChatMessageModel message, String newContent) async {
    try {
      final updated = await _repo.editMessage(message.id, newContent);
      _replaceMessage(updated);
    } catch (e) {
      emit(state.copyWith(errorMessage: ApiError.messageFrom(e)));
    }
  }

  Future<void> deleteMessage(String messageId) async {
    emit(state.copyWith(
      messages: state.messages.where((m) => m.id != messageId).toList(),
    ));
    try {
      await _repo.deleteMessage(messageId);
    } catch (e) {
      emit(state.copyWith(errorMessage: ApiError.messageFrom(e)));
      _reconcileHistory();
    }
  }

  void toggleReaction(String messageId, String emoji) {
    _socket.sendReaction(messageId, emoji);
  }

  void setReply(ChatMessageModel? message) {
    if (message == null) {
      emit(state.copyWith(clearReplyTarget: true));
    } else {
      emit(state.copyWith(replyTarget: message));
    }
  }

  void sendTyping(bool isTyping) => _socket.sendTyping(isTyping);

  void markRead() => _socket.sendRead();

  void clearError() => emit(state.copyWith(clearError: true));

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _addOptimistic(ChatMessageModel msg) {
    emit(state.copyWith(messages: [...state.messages, msg]));
  }

  void _upsertMessage(ChatMessageModel incoming) {
    final msgs = List<ChatMessageModel>.from(state.messages);
    final byId = msgs.indexWhere((m) => m.id == incoming.id);
    if (byId != -1) {
      msgs[byId] = incoming;
    } else if (incoming.clientMessageId != null) {
      final byClient = msgs.indexWhere(
          (m) => m.clientMessageId == incoming.clientMessageId);
      if (byClient != -1) {
        msgs[byClient] = incoming;
      } else {
        msgs.add(incoming);
      }
    } else {
      msgs.add(incoming);
    }
    emit(state.copyWith(messages: msgs));
  }

  void _replaceMessage(ChatMessageModel updated) {
    final msgs = state.messages.map((m) {
      return m.id == updated.id ? updated : m;
    }).toList();
    emit(state.copyWith(messages: msgs));
  }

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  Future<void> close() {
    _typingExpiry?.cancel();
    _socketSub?.cancel();
    _socket.dispose();
    return super.close();
  }
}
