import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/features/chat/data/models/chat_message_model.dart';

class MessageInput extends StatefulWidget {
  final bool isClosed;
  final bool isUploading;
  final ChatMessageModel? replyTarget;
  final void Function(String text) onSendText;
  final void Function(File file, String kind, String? caption) onSendAttachment;
  final VoidCallback? onTyping;
  final VoidCallback? onStopTyping;
  final VoidCallback? onCancelReply;

  const MessageInput({
    super.key,
    required this.isClosed,
    required this.isUploading,
    required this.onSendText,
    required this.onSendAttachment,
    this.replyTarget,
    this.onTyping,
    this.onStopTyping,
    this.onCancelReply,
  });

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final _ctrl = TextEditingController();
  bool _hasText = false;
  File? _pendingFile;
  String? _pendingKind; // 'image' | 'pdf'

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(MessageInput old) {
    super.didUpdateWidget(old);
    // Upload finished → clear staging area
    if (old.isUploading && !widget.isUploading && _pendingFile != null) {
      setState(() {
        _pendingFile = null;
        _pendingKind = null;
      });
    }
  }

  void _onTextChanged() {
    final has = _ctrl.text.trim().isNotEmpty;
    if (has != _hasText) setState(() => _hasText = has);
    if (has) {
      widget.onTyping?.call();
    } else {
      widget.onStopTyping?.call();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    if (_pendingFile != null) {
      final caption = _ctrl.text.trim();
      widget.onSendAttachment(
          _pendingFile!, _pendingKind!, caption.isEmpty ? null : caption);
      _ctrl.clear();
      // staging area clears in didUpdateWidget when isUploading goes false
    } else {
      final text = _ctrl.text.trim();
      if (text.isEmpty) return;
      widget.onSendText(text);
      _ctrl.clear();
    }
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() {
        _pendingFile = File(picked.path);
        _pendingKind = 'image';
      });
    }
  }

  Future<void> _pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result?.files.single.path != null) {
      setState(() {
        _pendingFile = File(result!.files.single.path!);
        _pendingKind = 'pdf';
      });
    }
  }

  void _clearPending() => setState(() {
        _pendingFile = null;
        _pendingKind = null;
      });

  bool get _canSend =>
      !widget.isUploading && (_hasText || _pendingFile != null);

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);

    if (widget.isClosed) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        color: AppColors.fillColor,
        child: Text(l.chat_closed_hint,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.descriptionColor)),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.replyTarget != null)
          _ReplyBar(message: widget.replyTarget!, onCancel: widget.onCancelReply),
        if (_pendingFile != null)
          _StagingArea(
            file: _pendingFile!,
            kind: _pendingKind!,
            isUploading: widget.isUploading,
            onCancel: widget.isUploading ? null : _clearPending,
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: const Border(top: BorderSide(color: AppColors.strokeColor)),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: _pendingFile == null
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(
                              end: 10, bottom: 2),
                          child: _CircleButton(
                            icon: Icons.attach_file,
                            color: AppColors.fillColor,
                            iconColor: AppColors.descriptionColor,
                            onTap: () => _showAttachSheet(context, l),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    maxLines: 4,
                    minLines: 1,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: l.chat_message_hint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: AppColors.fillColor,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: _canSend
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(
                              start: 10, bottom: 2),
                          child: _CircleButton(
                            icon: Icons.send,
                            color: AppColors.primary,
                            iconColor: Colors.white,
                            onTap: _send,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showAttachSheet(BuildContext context, S l) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.image, color: AppColors.primary),
              title: Text(l.chat_image),
              onTap: () {
                Navigator.pop(context);
                _pickImage();
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.picture_as_pdf, color: AppColors.error),
              title: Text(l.chat_pdf),
              onTap: () {
                Navigator.pop(context);
                _pickPdf();
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ── Staging area ──────────────────────────────────────────────────────────────

class _StagingArea extends StatelessWidget {
  final File file;
  final String kind;
  final bool isUploading;
  final VoidCallback? onCancel;

  const _StagingArea({
    required this.file,
    required this.kind,
    required this.isUploading,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      decoration: BoxDecoration(
        color: AppColors.splashBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.strokeColor),
      ),
      child: Stack(
        children: [
          _buildPreview(context),
          // Loading overlay
          if (isUploading)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                          strokeWidth: 3, color: Colors.white),
                      SizedBox(height: 8),
                      Text('جارٍ الرفع…',
                          style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          // Cancel button
          if (!isUploading)
            Positioned(
              top: 4,
              right: 4,
              child: GestureDetector(
                onTap: onCancel,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.close, size: 16, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPreview(BuildContext context) {
    if (kind == 'image') {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          file,
          height: 160,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    }
    // PDF
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Icon(Icons.picture_as_pdf, color: AppColors.error, size: 36),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              file.path.split('/').last,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: AppColors.textColor),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Reply bar ─────────────────────────────────────────────────────────────────

class _ReplyBar extends StatelessWidget {
  final ChatMessageModel message;
  final VoidCallback? onCancel;
  const _ReplyBar({required this.message, this.onCancel});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: AppColors.splashBg,
      child: Row(
        children: [
          const Icon(Icons.reply, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.chat_reply_to,
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600)),
                Text(
                  message.content ?? l.chat_image,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.descriptionColor),
                ),
              ],
            ),
          ),
          IconButton(
              icon: const Icon(Icons.close, size: 16), onPressed: onCancel),
        ],
      ),
    );
  }
}

// ── Reusable circular icon button ─────────────────────────────────────────────

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleButton({
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: iconColor, size: 22),
        ),
      ),
    );
  }
}
