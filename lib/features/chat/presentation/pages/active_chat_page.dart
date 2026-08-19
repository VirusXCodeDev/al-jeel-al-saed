import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:app/features/chat/data/models/chat_message_model.dart';
import 'package:app/features/chat/data/models/chat_room_model.dart';
import 'package:app/features/chat/data/repositories/chat_repository.dart';
import '../cubit/active_room/active_room_cubit.dart';
import '../cubit/active_room/active_room_state.dart';
import 'widgets/message_bubble.dart';
import 'widgets/message_input.dart';

// ── Entry point ───────────────────────────────────────────────────────────────

class ActiveChatPage extends StatelessWidget {
  final String roomId;
  final ChatRoomModel room;
  final String courseTitle;

  const ActiveChatPage({
    super.key,
    required this.roomId,
    required this.room,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ActiveRoomCubit(
        ChatRepository(ChatRemoteDatasource(ApiService())),
        roomId: roomId,
        initialRoom: room,
      )..init(),
      child: _ActiveChatView(courseTitle: courseTitle),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _ActiveChatView extends StatefulWidget {
  final String courseTitle;
  const _ActiveChatView({required this.courseTitle});

  @override
  State<_ActiveChatView> createState() => _ActiveChatViewState();
}

class _ActiveChatViewState extends State<_ActiveChatView>
    with WidgetsBindingObserver {
  final _scrollCtrl = ScrollController();
  Timer? _typingTimer;
  bool _initialScrollDone = false;

  bool get _isNearBottom {
    if (!_scrollCtrl.hasClients) return true;
    final pos = _scrollCtrl.position;
    return pos.maxScrollExtent - pos.pixels < 150;
  }

  void _scrollToBottom({bool animated = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollCtrl.hasClients) return;
      final max = _scrollCtrl.position.maxScrollExtent;
      if (animated) {
        _scrollCtrl.animateTo(max,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      } else {
        _scrollCtrl.jumpTo(max);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<ActiveRoomCubit>().markRead();
    }
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels <=
        _scrollCtrl.position.minScrollExtent + 80) {
      context.read<ActiveRoomCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollCtrl.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  void _onTyping() {
    final cubit = context.read<ActiveRoomCubit>();
    cubit.sendTyping(true);
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 3), () {
      cubit.sendTyping(false);
    });
  }

  void _onStopTyping() {
    _typingTimer?.cancel();
    context.read<ActiveRoomCubit>().sendTyping(false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActiveRoomCubit, ActiveRoomState>(
      listenWhen: (prev, curr) {
        if (curr.errorMessage != null) return true;
        if (prev.isLoadingHistory && !curr.isLoadingHistory) return true;
        if (!curr.isLoadingHistory &&
            !curr.isLoadingMore &&
            curr.messages.length > prev.messages.length) {
          return true;
        }
        return false;
      },
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
          context.read<ActiveRoomCubit>().clearError();
          return;
        }
        if (!_initialScrollDone) {
          _scrollToBottom(animated: false);
          _initialScrollDone = true;
        } else if (_isNearBottom) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        final l = S.of(context);
        final cubit = context.read<ActiveRoomCubit>();
        final room = state.room;
        final isPersonal = room?.type == ChatRoomType.personal;
        final otherId = isPersonal
            ? (room?.teacher?.id ?? room?.student?.id)
            : null;
        final isOnline = otherId != null
            ? state.presenceByUserId[otherId] ?? false
            : false;

        return Scaffold(
          appBar: _buildAppBar(context, l, state, room, isPersonal, isOnline),
          body: Column(
            children: [
              _SocketBanner(status: state.socketStatus, l: l),
              if (state.isLoadingHistory)
                const LinearProgressIndicator(minHeight: 2),
              Expanded(
                child: state.messages.isEmpty && !state.isLoadingHistory
                    ? Center(
                        child: Text(l.chat_no_rooms,
                            style: const TextStyle(
                                color: AppColors.descriptionColor)))
                    : ListView.builder(
                        controller: _scrollCtrl,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: state.messages.length +
                            (state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, i) {
                          if (i == 0 && state.isLoadingMore) {
                            return const Padding(
                              padding: EdgeInsets.all(8),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2)),
                            );
                          }
                          final idx =
                              state.isLoadingMore ? i - 1 : i;
                          final msg = state.messages[idx];
                          final isMine = msg.sender?.id == state.currentUserId;
                          final otherReadAt = state.room?.otherMemberLastReadAt;
                          final isRead = isMine &&
                              otherReadAt != null &&
                              !msg.createdAt.isAfter(otherReadAt);
                          return MessageBubble(
                            message: msg,
                            isMine: isMine,
                            isRead: isRead,
                            onReply: () => cubit.setReply(msg),
                            onEdit: () => _showEditDialog(context, msg),
                            onDelete: () => cubit.deleteMessage(msg.id),
                            onReact: (e) => cubit.toggleReaction(msg.id, e),
                          );
                        },
                      ),
              ),
              if (state.typingUsers.isNotEmpty)
                _TypingIndicator(users: state.typingUsers),
              Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom),
                child: MessageInput(
                  isClosed: state.isClosed,
                  isUploading: state.isSending,
                  replyTarget: state.replyTarget,
                  onSendText: cubit.sendText,
                  onSendAttachment: (file, kind, caption) {
                    if (kind == 'image') {
                      cubit.sendImage(file, caption: caption);
                    } else {
                      cubit.sendPdfHTTP(file, caption: caption);
                    }
                  },
                  onTyping: _onTyping,
                  onStopTyping: _onStopTyping,
                  onCancelReply: () => cubit.setReply(null),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    S l,
    ActiveRoomState state,
    ChatRoomModel? room,
    bool isPersonal,
    bool isOnline,
  ) {
    if (!isPersonal || room?.teacher == null) {
      return CustomAppBar(title: widget.courseTitle);
    }
    final teacher = room!.teacher!;
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: const BackButton(color: AppColors.textColor),
      title: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.splashBg,
            backgroundImage: teacher.image != null
                ? CachedNetworkImageProvider(teacher.image!)
                : null,
            child: teacher.image == null
                ? Text(
                    teacher.name?.isNotEmpty == true
                        ? teacher.name![0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
                  )
                : null,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(teacher.name ?? '',
                  style: const TextStyle(
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 15)),
              if (isOnline)
                Text(l.chat_online,
                    style: const TextStyle(
                        color: AppColors.success, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, ChatMessageModel msg) {
    final l = S.of(context);
    final ctrl = TextEditingController(text: msg.content ?? '');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l.chat_edit_message),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          autofocus: true,
          decoration: InputDecoration(hintText: l.chat_message_hint),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.common_cancel)),
          TextButton(
            onPressed: () {
              final text = ctrl.text.trim();
              if (text.isNotEmpty) {
                context.read<ActiveRoomCubit>().editMessage(msg, text);
              }
              Navigator.pop(context);
            },
            child: Text(l.chat_send),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _SocketBanner extends StatelessWidget {
  final SocketStatus status;
  final S l;
  const _SocketBanner({required this.status, required this.l});

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      SocketStatus.connecting => _banner(l.chat_reconnecting, AppColors.descriptionColor),
      SocketStatus.error => _banner(l.chat_reconnect_failed, AppColors.error),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _banner(String text, Color color) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 4),
        color: color.withValues(alpha: 0.1),
        child: Text(text,
            textAlign: TextAlign.center,
            style: TextStyle(color: color, fontSize: 12)),
      );
}

class _TypingIndicator extends StatelessWidget {
  final List<({String userId, String? userName, String? userImage})> users;
  const _TypingIndicator({required this.users});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final names = users.map((u) => u.userName ?? '').where((n) => n.isNotEmpty).join(', ');
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4),
      child: Text(
        names.isNotEmpty ? '$names ${l.chat_typing}' : l.chat_typing,
        style: const TextStyle(
            color: AppColors.descriptionColor,
            fontSize: 12,
            fontStyle: FontStyle.italic),
      ),
    );
  }
}
