import 'dart:io';
import 'package:dio/dio.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/chat_message_model.dart';
import '../models/chat_room_model.dart';

class ChatRemoteDatasource {
  final ApiService _api;
  ChatRemoteDatasource(this._api);

  // ── Rooms ──────────────────────────────────────────────────────────────────

  Future<List<ChatRoomModel>> getCourseRooms(String courseId) async {
    final response = await _api.get(
      ChatEndpoints.rooms,
      queryParameters: {'courseId': courseId, 'page': 1, 'limit': 10},
    ) as Map<String, dynamic>;
    final data = response['data'] as Map<String, dynamic>;
    final items = data['items'] as List<dynamic>? ?? [];
    return items
        .map((r) => ChatRoomModel.fromJson(r as Map<String, dynamic>))
        .toList();
  }

  Future<List<ChatRoomModel>> getGlobalRooms({
    int page = 1,
    int limit = 20,
    String? search,
    bool? hasUnread,
  }) async {
    final response = await _api.get(
      ChatEndpoints.globalRooms,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        'hasUnread': ?hasUnread,
      },
    ) as Map<String, dynamic>;
    final data = response['data'] as Map<String, dynamic>;
    final items = data['items'] as List<dynamic>? ?? [];
    return items
        .map((r) => ChatRoomModel.fromJson(r as Map<String, dynamic>))
        .toList();
  }

  // ── Messages ───────────────────────────────────────────────────────────────

  Future<({List<ChatMessageModel> messages, String? nextCursor, ChatRoomModel? room})>
      getMessages(
    String roomId, {
    int limit = 20,
    String? cursor,
  }) async {
    final response = await _api.get(
      ChatEndpoints.messages(roomId),
      queryParameters: {
        'limit': limit,
        'cursor': ?cursor,
      },
    ) as Map<String, dynamic>;

    final data = response['data'] as Map<String, dynamic>;
    final items = data['items'] as List<dynamic>? ?? [];
    final roomRaw = data['room'] as Map<String, dynamic>?;

    return (
      messages: items
          .map((m) => ChatMessageModel.fromJson(m as Map<String, dynamic>))
          .toList(),
      nextCursor: data['nextCursor'] as String?,
      room: roomRaw != null
          ? ChatRoomModel.fromJson({
              'id': roomId,
              'type': roomRaw['type'],
              'isClosed': roomRaw['isClosed'],
              'createdAt': DateTime.now().toIso8601String(),
              'otherMemberLastReadAt': roomRaw['otherMemberLastReadAt'],
            })
          : null,
    );
  }

  Future<ChatMessageModel> sendMessage(
    String roomId, {
    required String clientMessageId,
    String type = 'TEXT',
    String? content,
    String? mediaUrl,
    String? mediaKey,
    String? fileName,
    int? fileSize,
    int? duration,
    String? replyToId,
  }) async {
    final response = await _api.post(
      ChatEndpoints.messages(roomId),
      {
        'clientMessageId': clientMessageId,
        'type': type,
        if (content != null && content.isNotEmpty) 'content': content,
        'mediaUrl': ?mediaUrl,
        'mediaKey': ?mediaKey,
        'fileName': ?fileName,
        'fileSize': ?fileSize,
        'duration': ?duration,
        'replyToId': ?replyToId,
      },
    ) as Map<String, dynamic>;
    return ChatMessageModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<ChatMessageModel> editMessage(
      String messageId, String content) async {
    final response = await _api.patch(
      ChatEndpoints.editMessage(messageId),
      body: {'content': content},
    ) as Map<String, dynamic>;
    return ChatMessageModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<void> deleteMessage(String messageId) async {
    await _api.delete(ChatEndpoints.deleteMessage(messageId));
  }

  Future<bool> muteRoom(String roomId, {required bool isMuted}) async {
    final response = await _api.patch(
      ChatEndpoints.muteRoom(roomId),
      body: {'isMuted': isMuted},
    ) as Map<String, dynamic>;
    final data = response['data'] as Map<String, dynamic>?;
    return data?['isMuted'] as bool? ?? isMuted;
  }

  // ── Upload ─────────────────────────────────────────────────────────────────

  Future<({String cdnUrl, String fileKey, int fileSize, String mimeType})>
      uploadFile(
    File file,
    String roomId, {
    required String fileKind,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split('/').last,
      ),
      'resourceType': 'chat',
      'fileKind': fileKind,
      'entityId': roomId,
      'roomId': roomId,
    });

    final response = await _api.postFormData(
      UploadEndpoints.proxy,
      formData,
    ) as Map<String, dynamic>;

    final data = response['data'] as Map<String, dynamic>;
    return (
      cdnUrl: data['cdnUrl'] as String,
      fileKey: data['fileKey'] as String,
      fileSize: (data['fileSize'] as num).toInt(),
      mimeType: data['mimeType'] as String,
    );
  }
}
