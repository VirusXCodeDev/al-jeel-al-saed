import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/features/chat/data/models/chat_room_model.dart';
import 'package:app/features/chat/data/repositories/chat_repository.dart';
import 'package:app/features/chat/data/datasources/chat_remote_datasource.dart';
import '../cubit/room_list/room_list_cubit.dart';
import '../cubit/room_list/room_list_state.dart';

class ChatRoomsPage extends StatelessWidget {
  final String courseId;
  final String courseTitle;

  const ChatRoomsPage({
    super.key,
    required this.courseId,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RoomListCubit(
        ChatRepository(ChatRemoteDatasource(ApiService())),
        courseId: courseId,
      )..loadRooms(),
      child: _ChatRoomsView(courseTitle: courseTitle),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _ChatRoomsView extends StatelessWidget {
  final String courseTitle;
  const _ChatRoomsView({required this.courseTitle});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _Header(courseTitle: courseTitle),
          Expanded(
            child: BlocBuilder<RoomListCubit, RoomListState>(
              builder: (context, state) {
                if (state is RoomListLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is RoomListError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: AppColors.error.withValues(alpha: 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.error_outline_rounded,
                                size: 36, color: AppColors.error),
                          ),
                          const SizedBox(height: 16),
                          Text(state.message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: AppColors.descriptionColor,
                                  fontSize: 14,
                                  height: 1.6)),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: () =>
                                context.read<RoomListCubit>().loadRooms(),
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: Text(l.common_retry),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (state is RoomListLoaded) {
                  final rooms = <(String label, ChatRoomModel room)>[];
                  if (state.courseRoom != null) {
                    rooms.add((l.chat_room_type_course, state.courseRoom!));
                  }
                  if (state.personalRoom != null) {
                    rooms.add((l.chat_room_type_personal, state.personalRoom!));
                  }

                  if (rooms.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 88,
                              height: 88,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.08),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.chat_bubble_outline_rounded,
                                size: 42,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              l.chat_no_rooms,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 15,
                                color: AppColors.descriptionColor,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                        16, 20, 16, 24 + MediaQuery.of(context).padding.bottom),
                    itemCount: rooms.length,
                    itemBuilder: (context, i) {
                      final (label, room) = rooms[i];
                      final isCourse = room.type == ChatRoomType.course;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _RoomCard(
                          room: room,
                          label: label,
                          isCourse: isCourse,
                          courseTitle: courseTitle,
                          onTap: () => context.push(
                            AppRoutes.activeChat,
                            extra: {
                              'roomId': room.id,
                              'room': room,
                              'courseTitle': courseTitle,
                            },
                          ),
                        ),
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final String courseTitle;
  const _Header({required this.courseTitle});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(20, top + 12, 20, 28),
      child: Stack(
        children: [
          // Decorative background circles
          Positioned(
            left: -20,
            bottom: -10,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            left: 40,
            top: 0,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).chat_rooms_title,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          courseTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Decorative icon
                  Icon(
                    Icons.chat_bubble_rounded,
                    color: Colors.white.withValues(alpha: 0.20),
                    size: 40,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Room card ─────────────────────────────────────────────────────────────────

class _RoomCard extends StatelessWidget {
  final ChatRoomModel room;
  final String label;
  final bool isCourse;
  final String courseTitle;
  final VoidCallback onTap;

  const _RoomCard({
    required this.room,
    required this.label,
    required this.isCourse,
    required this.courseTitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final teacher = room.teacher;
    final preview = room.latestMessage?.displayText;
    final lastActivity = room.lastActivityAt;
    final lang = Localizations.localeOf(context).languageCode;
    final timeStr = lastActivity != null
        ? timeago.format(lastActivity,
            locale: lang == 'ar' ? 'ar' : 'en')
        : null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left accent strip + icon/avatar
            _RoomAvatar(
              isCourse: isCourse,
              teacher: teacher,
            ),
            const SizedBox(width: 14),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            label,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        if (timeStr != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            timeStr,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 11,
                              color: AppColors.descriptionColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (!isCourse && teacher?.name != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        teacher!.name!,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    if (preview != null) ...[
                      const SizedBox(height: 5),
                      Text(
                        preview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.descriptionColor,
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (room.unreadCount > 0) ...[
                      const SizedBox(height: 6),
                      _UnreadBadge(count: room.unreadCount),
                    ],
                  ],
                ),
              ),
            ),
            // Chevron
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.primary,
                size: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Room avatar ───────────────────────────────────────────────────────────────

class _RoomAvatar extends StatelessWidget {
  final bool isCourse;
  final dynamic teacher;

  const _RoomAvatar({required this.isCourse, this.teacher});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.horizontal(right: Radius.circular(18)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: isCourse
            ? const Icon(Icons.groups_rounded, color: Colors.white, size: 30)
            : _teacherAvatar(),
      ),
    );
  }

  Widget _teacherAvatar() {
    final imageUrl = teacher?.image as String?;
    final name = teacher?.name as String?;

    if (imageUrl != null) {
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: 38,
          height: 38,
          fit: BoxFit.cover,
          placeholder: (_, _) => _initials(name),
          errorWidget: (_, _, _) => _initials(name),
        ),
      );
    }
    return _initials(name);
  }

  Widget _initials(String? name) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        name?.isNotEmpty == true ? name![0].toUpperCase() : '?',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}

// ── Unread badge ──────────────────────────────────────────────────────────────

class _UnreadBadge extends StatelessWidget {
  final int count;
  const _UnreadBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        count > 99 ? '+99' : '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
