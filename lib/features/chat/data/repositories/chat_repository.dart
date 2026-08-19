import 'dart:io';
import 'dart:async';
import 'package:uuid/uuid.dart';
import '../datasources/chat_remote_datasource.dart';
import '../datasources/chat_socket.dart';
import '../models/chat_message_model.dart';
import '../models/chat_room_model.dart';

class ChatRepository {
  final ChatRemoteDatasource _remote;
  final _uuid = const Uuid();

  ChatRepository(this._remote);

  // ── Rooms ──────────────────────────────────────────────────────────────────

  Future<List<ChatRoomModel>> getCourseRooms(String courseId) =>
      _remote.getCourseRooms(courseId);

  Future<List<ChatRoomModel>> getGlobalRooms({
    int page = 1,
    int limit = 20,
    String? search,
    bool? hasUnread,
  }) =>
      _remote.getGlobalRooms(
          page: page, limit: limit, search: search, hasUnread: hasUnread);

  // ── Messages ───────────────────────────────────────────────────────────────

  Future<({List<ChatMessageModel> messages, String? nextCursor, ChatRoomModel? room})>
      getMessages(String roomId, {int limit = 20, String? cursor}) =>
          _remote.getMessages(roomId, limit: limit, cursor: cursor);

  Future<ChatMessageModel> sendTextHTTP(String roomId, String content,
          {String? replyToId}) =>
      _remote.sendMessage(
        roomId,
        clientMessageId: _uuid.v4(),
        content: content,
        replyToId: replyToId,
      );

  Future<ChatMessageModel> sendMediaHTTP(
    String roomId, {
    required String clientMessageId,
    required String type,
    required String mediaUrl,
    required String mediaKey,
    String? fileName,
    int? fileSize,
    int? duration,
    String? content,
    String? replyToId,
  }) =>
      _remote.sendMessage(
        roomId,
        clientMessageId: clientMessageId,
        type: type,
        content: content,
        mediaUrl: mediaUrl,
        mediaKey: mediaKey,
        fileName: fileName,
        fileSize: fileSize,
        duration: duration,
        replyToId: replyToId,
      );

  Future<ChatMessageModel> editMessage(String messageId, String content) =>
      _remote.editMessage(messageId, content);

  Future<void> deleteMessage(String messageId) =>
      _remote.deleteMessage(messageId);

  Future<bool> muteRoom(String roomId, {required bool isMuted}) =>
      _remote.muteRoom(roomId, isMuted: isMuted);

  // ── Upload ─────────────────────────────────────────────────────────────────

  Future<({String cdnUrl, String fileKey, int fileSize, String mimeType})>
      uploadFile(File file, String roomId, {required String fileKind}) =>
          _remote.uploadFile(file, roomId, fileKind: fileKind);

  String newClientId() => _uuid.v4();

  // ── WebSocket ──────────────────────────────────────────────────────────────

  ChatSocket createSocket() => ChatSocket();
}
