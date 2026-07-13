import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'package:app/features/notifications/data/models/notification_model.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';

// ── Entry point ───────────────────────────────────────────────────────────────

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          NotificationsCubit(NotificationsRemoteDatasource(ApiService()))
            ..fetchNotifications(),
      child: const _NotificationsView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _NotificationsView extends StatefulWidget {
  const _NotificationsView();

  @override
  State<_NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<_NotificationsView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      context.read<NotificationsCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l.notifications_title,
        actions: [
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (ctx, state) {
              if (state is! NotificationsLoaded) return const SizedBox.shrink();
              if (state.unreadCount == 0) return const SizedBox.shrink();
              return TextButton(
                onPressed: () =>
                    ctx.read<NotificationsCubit>().markAllAsRead(),
                child: Text(
                  S.of(ctx).notifications_mark_all,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state is NotificationsInitial || state is NotificationsLoading) {
            return _buildSkeletons();
          }
          if (state is NotificationsError) {
            return _buildError(state.message, context);
          }
          if (state is NotificationsLoaded) {
            if (state.notifications.isEmpty) return _buildEmpty(context);
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () =>
                  context.read<NotificationsCubit>().fetchNotifications(),
              child: ListView.builder(
                controller: _scrollController,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: state.notifications.length +
                    (state.isLoadingMore ? 1 : 0),
                itemBuilder: (ctx, i) {
                  if (i >= state.notifications.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                            strokeWidth: 2,
                          ),
                        ),
                      ),
                    );
                  }
                  final n = state.notifications[i];
                  return _NotificationCard(
                    notification: n,
                    onTap: () =>
                        context.read<NotificationsCubit>().markAsRead(n.id),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSkeletons() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: 7,
      itemBuilder: (_, i) => const _NotificationSkeleton(),
    );
  }

  Widget _buildError(String message, BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded,
                size: 52, color: AppColors.descriptionColor),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 14,
                height: 1.6,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () =>
                  context.read<NotificationsCubit>().fetchNotifications(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(
                S.of(context).common_retry,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    final l = S.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: AppColors.splashBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_off_outlined,
              size: 38,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l.notifications_empty_title,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l.notifications_empty_subtitle,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Notification card ─────────────────────────────────────────────────────────

class _NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final unread = !notification.isRead;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: unread
                ? AppColors.primary.withValues(alpha: 0.06)
                : AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: unread
                  ? AppColors.primary.withValues(alpha: 0.18)
                  : AppColors.fillColor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Time + unread dot (LEFT in RTL = end)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (notification.timeAgo.isNotEmpty)
                      Text(
                        notification.timeAgo,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 11,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    if (unread) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(width: 10),
                // Title + body (CENTER)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        notification.title,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          fontWeight:
                              unread ? FontWeight.w700 : FontWeight.w500,
                          color: AppColors.textColor,
                          height: 1.4,
                        ),
                      ),
                      if (notification.body.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          notification.body,
                          textAlign: TextAlign.end,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 12,
                            color: AppColors.descriptionColor,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Type icon (RIGHT in RTL = start)
                _TypeIcon(type: notification.type),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Type icon ─────────────────────────────────────────────────────────────────

class _TypeIcon extends StatelessWidget {
  final String type;
  const _TypeIcon({required this.type});

  IconData get _icon {
    switch (type.toLowerCase()) {
      case 'course':
        return Icons.school_rounded;
      case 'quiz':
        return Icons.quiz_rounded;
      case 'payment':
        return Icons.credit_card_rounded;
      case 'announcement':
        return Icons.campaign_rounded;
      case 'lesson':
        return Icons.play_lesson_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Color get _color {
    switch (type.toLowerCase()) {
      case 'course':
        return AppColors.primary;
      case 'quiz':
        return const Color(0xFF8B5CF6);
      case 'payment':
        return AppColors.success;
      case 'announcement':
        return AppColors.secondary;
      case 'lesson':
        return const Color(0xFF06B6D4);
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(_icon, color: _color, size: 22),
    );
  }
}

// ── Skeleton ──────────────────────────────────────────────────────────────────

class _NotificationSkeleton extends StatelessWidget {
  const _NotificationSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.fillColor),
        ),
        child: Row(
          children: [
            const _SkeletonBox(width: 50, height: 10),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const _SkeletonBox(width: double.infinity, height: 13),
                  const SizedBox(height: 8),
                  _SkeletonBox(
                      width: MediaQuery.of(context).size.width * 0.55,
                      height: 11),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const _SkeletonBox(width: 44, height: 44, radius: 22),
          ],
        ),
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  const _SkeletonBox(
      {required this.width, required this.height, this.radius = 6});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.fillColor,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
