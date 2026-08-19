import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/features/chat/data/models/chat_message_model.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessageModel message;
  final bool isMine;
  final bool isRead;
  final VoidCallback? onReply;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final void Function(String emoji)? onReact;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
    this.isRead = false,
    this.onReply,
    this.onEdit,
    this.onDelete,
    this.onReact,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () => _showOptions(context),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 12),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: isMine ? AppColors.primary : AppColors.splashBg,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isMine ? 16 : 4),
                bottomRight: Radius.circular(isMine ? 4 : 16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isMine && message.sender?.name != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      message.sender!.name!,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                if (message.replyTo != null) _ReplyPreview(message.replyTo!, isMine: isMine),
                _buildBody(context),
                const SizedBox(height: 4),
                _StatusRow(
                  time: _formatTime(message.createdAt),
                  isMine: isMine,
                  isPending: message.isPending,
                  hasFailed: message.hasFailed,
                  isRead: isRead,
                ),
                if (message.reactions.isNotEmpty) _ReactionsRow(message.reactions),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (message.type) {
      case ChatMessageType.image:
        final url = message.mediaUrl;
        if (url != null) {
          return GestureDetector(
            onTap: () => _openImage(context, url),
            child: Hero(
              tag: 'chat_img_${message.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: url,
                  width: 200,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const SizedBox(
                      height: 120,
                      child: Center(child: CircularProgressIndicator())),
                  errorWidget: (_, _, _) =>
                      const Icon(Icons.broken_image, size: 40),
                ),
              ),
            ),
          );
        }
        return const SizedBox.shrink();

      case ChatMessageType.pdf:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.picture_as_pdf,
                color: isMine ? Colors.white : AppColors.error),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                message.fileName ?? S.of(context).chat_pdf,
                style: TextStyle(
                  color: isMine ? Colors.white : AppColors.textColor,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        );

      case ChatMessageType.audio:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.audiotrack,
                color: isMine ? Colors.white : AppColors.primary),
            const SizedBox(width: 6),
            Text(
              S.of(context).chat_audio,
              style: TextStyle(
                  color: isMine ? Colors.white : AppColors.textColor),
            ),
          ],
        );

      case ChatMessageType.text:
        return Text(
          message.content ?? '',
          style: TextStyle(
            color: isMine ? Colors.white : AppColors.textColor,
            fontSize: 14,
          ),
        );
    }
  }

  void _openImage(BuildContext context, String url) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        pageBuilder: (_, _, _) => _FullscreenImageViewer(
          url: url,
          heroTag: 'chat_img_${message.id}',
        ),
      ),
    );
  }

  static String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  void _showOptions(BuildContext context) {
    final l = S.of(context);
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.reply),
              title: Text(l.chat_reply_to),
              onTap: () {
                Navigator.pop(context);
                onReply?.call();
              },
            ),
            if (isMine && message.type == ChatMessageType.text)
              ListTile(
                leading: const Icon(Icons.edit),
                title: Text(l.chat_edit_message),
                onTap: () {
                  Navigator.pop(context);
                  onEdit?.call();
                },
              ),
            if (isMine)
              ListTile(
                leading: const Icon(Icons.delete, color: AppColors.error),
                title: Text(l.chat_delete_message,
                    style: const TextStyle(color: AppColors.error)),
                onTap: () {
                  Navigator.pop(context);
                  _confirmDelete(context);
                },
              ),
            const SizedBox(height: 8),
            _EmojiReactionRow(onReact: (e) {
              Navigator.pop(context);
              onReact?.call(e);
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final l = S.of(context);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(l.chat_delete_confirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.common_cancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onDelete?.call();
            },
            child: Text(l.chat_delete_message,
                style: const TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

// ── Status row (time + sent/read indicators) ──────────────────────────────────

class _StatusRow extends StatelessWidget {
  final String time;
  final bool isMine;
  final bool isPending;
  final bool hasFailed;
  final bool isRead;

  const _StatusRow({
    required this.time,
    required this.isMine,
    required this.isPending,
    required this.hasFailed,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    final timeColor =
        isMine ? Colors.white70 : AppColors.descriptionColor;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(time, style: TextStyle(fontSize: 10, color: timeColor)),
        if (isMine) ...[
          const SizedBox(width: 4),
          _buildIcon(),
        ],
      ],
    );
  }

  Widget _buildIcon() {
    if (hasFailed) {
      return const Icon(Icons.error_outline, size: 13, color: Colors.redAccent);
    }
    if (isPending) {
      return const SizedBox(
        width: 12,
        height: 12,
        child: CircularProgressIndicator(
          strokeWidth: 1.5,
          color: Colors.white54,
        ),
      );
    }
    if (isRead) {
      return const Icon(Icons.done_all, size: 14, color: Color(0xFF64B5F6));
    }
    return const Icon(Icons.check, size: 13, color: Colors.white70);
  }
}

// ── Reply preview ─────────────────────────────────────────────────────────────

class _ReplyPreview extends StatelessWidget {
  final ChatReplyModel reply;
  final bool isMine;
  const _ReplyPreview(this.reply, {required this.isMine});

  @override
  Widget build(BuildContext context) {
    final bgColor = isMine ? Colors.white24 : AppColors.primary.withValues(alpha: 0.08);
    final nameColor = isMine ? Colors.white : AppColors.primary;
    final textColor = isMine ? Colors.white70 : AppColors.textColor;
    final borderColor = isMine ? Colors.white54 : AppColors.primary;
    final isImage = reply.type == ChatMessageType.image;

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(color: borderColor, width: 3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (reply.senderName != null)
                    Text(
                      reply.senderName!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: nameColor,
                      ),
                    ),
                  if (isImage && reply.content == null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.image, size: 14, color: textColor),
                        const SizedBox(width: 4),
                        Text(
                          S.of(context).chat_image,
                          style: TextStyle(fontSize: 12, color: textColor),
                        ),
                      ],
                    )
                  else
                    Text(
                      reply.content ?? reply.fileName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: textColor),
                    ),
                ],
              ),
            ),
          ),
          if (isImage && reply.mediaUrl != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
              child: CachedNetworkImage(
                imageUrl: reply.mediaUrl!,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                placeholder: (_, _) => Container(
                  width: 48,
                  height: 48,
                  color: Colors.black12,
                  child: const Icon(Icons.image, size: 20, color: Colors.white54),
                ),
                errorWidget: (_, _, _) => Container(
                  width: 48,
                  height: 48,
                  color: Colors.black12,
                  child: const Icon(Icons.broken_image, size: 20, color: Colors.white54),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ReactionsRow extends StatelessWidget {
  final List<ChatReactionModel> reactions;
  const _ReactionsRow(this.reactions);

  @override
  Widget build(BuildContext context) {
    final grouped = <String, int>{};
    for (final r in reactions) {
      grouped[r.emoji] = (grouped[r.emoji] ?? 0) + 1;
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        spacing: 4,
        children: grouped.entries.map((e) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text('${e.key} ${e.value}', style: const TextStyle(fontSize: 12)),
          );
        }).toList(),
      ),
    );
  }
}

class _EmojiReactionRow extends StatelessWidget {
  final void Function(String emoji) onReact;
  const _EmojiReactionRow({required this.onReact});

  static const _emojis = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: _emojis
          .map((e) => GestureDetector(
                onTap: () => onReact(e),
                child: Text(e, style: const TextStyle(fontSize: 26)),
              ))
          .toList(),
    );
  }
}

// ── Fullscreen image viewer ───────────────────────────────────────────────────

class _FullscreenImageViewer extends StatelessWidget {
  final String url;
  final String heroTag;
  const _FullscreenImageViewer({required this.url, required this.heroTag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4,
          child: Hero(
            tag: heroTag,
            child: CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.contain,
              placeholder: (_, _) =>
                  const CircularProgressIndicator(color: Colors.white),
              errorWidget: (_, _, _) =>
                  const Icon(Icons.broken_image, color: Colors.white, size: 60),
            ),
          ),
        ),
      ),
    );
  }
}
