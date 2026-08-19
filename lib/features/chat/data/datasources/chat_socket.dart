import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:app/core/utils/app_env.dart';
import 'package:app/core/utils/endpoints.dart';
import 'package:app/core/services/secure_storage_service.dart';
import '../models/chat_message_model.dart';

// ── Event types ───────────────────────────────────────────────────────────────

sealed class ChatSocketEvent {}

class ChatSocketConnected extends ChatSocketEvent {
  final String roomId;
  ChatSocketConnected(this.roomId);
}

class ChatSocketMessageReceived extends ChatSocketEvent {
  final ChatMessageModel message;
  ChatSocketMessageReceived(this.message);
}

class ChatSocketMessageUpdated extends ChatSocketEvent {
  final ChatMessageModel message;
  ChatSocketMessageUpdated(this.message);
}

class ChatSocketMessageDeleted extends ChatSocketEvent {
  final String messageId;
  ChatSocketMessageDeleted(this.messageId);
}

class ChatSocketTyping extends ChatSocketEvent {
  final String userId;
  final String? userName;
  final String? userImage;
  final bool isTyping;
  ChatSocketTyping({
    required this.userId,
    this.userName,
    this.userImage,
    required this.isTyping,
  });
}

class ChatSocketPresenceSnapshot extends ChatSocketEvent {
  final List<({String userId, bool isOnline, DateTime? lastSeenAt})> users;
  ChatSocketPresenceSnapshot(this.users);
}

class ChatSocketPresence extends ChatSocketEvent {
  final String userId;
  final bool isOnline;
  final DateTime? lastSeenAt;
  ChatSocketPresence({
    required this.userId,
    required this.isOnline,
    this.lastSeenAt,
  });
}

class ChatSocketReadReceipt extends ChatSocketEvent {
  final String userId;
  final DateTime lastReadAt;
  ChatSocketReadReceipt({required this.userId, required this.lastReadAt});
}

class ChatSocketReactionUpdated extends ChatSocketEvent {
  final String messageId;
  final List<ChatReactionModel> reactions;
  ChatSocketReactionUpdated({
    required this.messageId,
    required this.reactions,
  });
}

class ChatSocketRoomReset extends ChatSocketEvent {
  final String roomId;
  ChatSocketRoomReset(this.roomId);
}

class ChatSocketError extends ChatSocketEvent {
  final String message;
  ChatSocketError(this.message);
}

class ChatSocketDisconnected extends ChatSocketEvent {}

// ── Socket manager ────────────────────────────────────────────────────────────

class ChatSocket {
  WebSocketChannel? _channel;
  StreamSubscription? _sub;
  final _eventCtrl = StreamController<ChatSocketEvent>.broadcast();

  Stream<ChatSocketEvent> get events => _eventCtrl.stream;

  bool _disposed = false;
  int _retryCount = 0;
  static const int _maxRetries = 10;
  Timer? _retryTimer;
  String? _currentRoomId;

  static String _wsBaseUrl() {
    final base = AppEnvironment.baseUrl;
    return base
        .replaceFirst('https://', 'wss://')
        .replaceFirst('http://', 'ws://');
  }

  Future<void> connect(String roomId) async {
    _disposed = false;
    _currentRoomId = roomId;
    _retryCount = 0;
    await _doConnect(roomId);
  }

  Future<void> _doConnect(String roomId) async {
    final token = await SecureStorageService.getToken();
    if (token == null || _disposed) return;

    final uri = Uri.parse(
      '${_wsBaseUrl()}${ChatEndpoints.wsPath}?roomId=${Uri.encodeQueryComponent(roomId)}',
    );

    try {
      _channel = IOWebSocketChannel.connect(
        uri,
        headers: {'Authorization': 'Bearer $token'},
      );

      _sub = _channel!.stream.listen(
        _onData,
        onError: _onError,
        onDone: _onDone,
        cancelOnError: false,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('[ChatSocket] connect error: $e');
      _scheduleRetry(roomId);
    }
  }

  void _onData(dynamic raw) {
    _retryCount = 0;
    try {
      final json = jsonDecode(raw as String) as Map<String, dynamic>;
      final type = json['type'] as String?;
      final data = json['data'];

      switch (type) {
        case 'connected':
          _eventCtrl.add(ChatSocketConnected(json['roomId'] as String? ?? ''));

        case 'message':
        case 'new_message':
          final msgRaw = (data ?? json['message']) as Map<String, dynamic>?;
          if (msgRaw != null) {
            _eventCtrl
                .add(ChatSocketMessageReceived(ChatMessageModel.fromJson(msgRaw)));
          }

        case 'message_updated':
          if (data is Map<String, dynamic>) {
            _eventCtrl
                .add(ChatSocketMessageUpdated(ChatMessageModel.fromJson(data)));
          }

        case 'message_deleted':
          final id = (data as Map<String, dynamic>?)?['id'] as String?;
          if (id != null) _eventCtrl.add(ChatSocketMessageDeleted(id));

        case 'typing':
          if (data is Map<String, dynamic>) {
            _eventCtrl.add(ChatSocketTyping(
              userId: data['userId'] as String,
              userName: data['userName'] as String?,
              userImage: data['userImage'] as String?,
              isTyping: data['isTyping'] as bool? ?? false,
            ));
          }

        case 'presence_snapshot':
          if (data is List) {
            final users = data.map((e) {
              final m = e as Map<String, dynamic>;
              final ls = m['lastSeenAt'] as String?;
              return (
                userId: m['userId'] as String,
                isOnline: m['isOnline'] as bool? ?? false,
                lastSeenAt: ls != null ? DateTime.tryParse(ls) : null,
              );
            }).toList();
            _eventCtrl.add(ChatSocketPresenceSnapshot(users));
          }

        case 'presence':
          if (data is Map<String, dynamic>) {
            final ls = data['lastSeenAt'] as String?;
            _eventCtrl.add(ChatSocketPresence(
              userId: data['userId'] as String,
              isOnline: data['isOnline'] as bool? ?? false,
              lastSeenAt: ls != null ? DateTime.tryParse(ls) : null,
            ));
          }

        case 'read':
          if (data is Map<String, dynamic>) {
            final lra = data['lastReadAt'] as String?;
            if (lra != null) {
              _eventCtrl.add(ChatSocketReadReceipt(
                userId: data['userId'] as String,
                lastReadAt: DateTime.parse(lra),
              ));
            }
          }

        case 'reaction_updated':
          if (data is Map<String, dynamic>) {
            final id = data['id'] as String?;
            final rawReactions = data['reactions'] as List<dynamic>?;
            if (id != null) {
              _eventCtrl.add(ChatSocketReactionUpdated(
                messageId: id,
                reactions: rawReactions
                        ?.map((r) => ChatReactionModel.fromJson(
                            r as Map<String, dynamic>))
                        .toList() ??
                    [],
              ));
            }
          }

        case 'room_reset':
          final rid = (data as Map<String, dynamic>?)?['roomId'] as String?;
          if (rid != null) _eventCtrl.add(ChatSocketRoomReset(rid));

        case 'error':
          _eventCtrl.add(ChatSocketError(
              json['message'] as String? ?? 'خطأ غير معروف'));

        default:
          if (kDebugMode) debugPrint('[ChatSocket] unknown event: $type');
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[ChatSocket] parse error: $e');
    }
  }

  void _onError(Object error) {
    if (kDebugMode) debugPrint('[ChatSocket] error: $error');
    _scheduleRetry(_currentRoomId!);
  }

  void _onDone() {
    if (_disposed) {
      _eventCtrl.add(ChatSocketDisconnected());
      return;
    }
    _scheduleRetry(_currentRoomId!);
  }

  void _scheduleRetry(String roomId) {
    if (_disposed || _retryCount >= _maxRetries) {
      if (_retryCount >= _maxRetries) {
        _eventCtrl.add(ChatSocketError('تعذّر الاتصال بعد عدة محاولات'));
      }
      return;
    }
    final delay = Duration(seconds: (1 << _retryCount).clamp(1, 30));
    _retryCount++;
    if (kDebugMode) {
      debugPrint('[ChatSocket] retry #$_retryCount in ${delay.inSeconds}s');
    }
    _retryTimer = Timer(delay, () => _doConnect(roomId));
  }

  // ── Outgoing events ────────────────────────────────────────────────────────

  void sendText({
    required String clientMessageId,
    required String content,
    String? replyToId,
  }) =>
      _send({
        'type': 'message',
        'clientMessageId': clientMessageId,
        'content': content,
        'messageType': 'TEXT',
        'replyToId': ?replyToId,
      });

  void sendMedia({
    required String clientMessageId,
    required String messageType,
    required String mediaUrl,
    required String mediaKey,
    String? fileName,
    int? fileSize,
    int? duration,
    String? content,
    String? replyToId,
  }) =>
      _send({
        'type': 'message',
        'clientMessageId': clientMessageId,
        'messageType': messageType,
        'mediaUrl': mediaUrl,
        'mediaKey': mediaKey,
        'content': ?content,
        'fileName': ?fileName,
        'fileSize': ?fileSize,
        'duration': ?duration,
        'replyToId': ?replyToId,
      });

  void sendTyping(bool isTyping) =>
      _send({'type': 'typing', 'isTyping': isTyping});

  void sendRead() => _send({'type': 'read'});

  void sendReaction(String messageId, String emoji) =>
      _send({'type': 'react', 'messageId': messageId, 'emoji': emoji});

  void _send(Map<String, dynamic> payload) {
    try {
      _channel?.sink.add(jsonEncode(payload));
    } catch (e) {
      if (kDebugMode) debugPrint('[ChatSocket] send error: $e');
    }
  }

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  void dispose() {
    _disposed = true;
    _retryTimer?.cancel();
    _sub?.cancel();
    _channel?.sink.close();
    _eventCtrl.close();
  }
}
