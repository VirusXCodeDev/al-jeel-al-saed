import 'package:app/features/notifications/data/models/notification_model.dart';

sealed class NotificationsState {}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsLoaded extends NotificationsState {
  final List<NotificationModel> notifications;
  final bool isLoadingMore;
  final bool hasMore;
  final int page;
  final String? loadMoreError;

  NotificationsLoaded({
    required this.notifications,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.page = 1,
    this.loadMoreError,
  });

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  NotificationsLoaded copyWith({
    List<NotificationModel>? notifications,
    bool? isLoadingMore,
    bool? hasMore,
    int? page,
    String? loadMoreError,
  }) =>
      NotificationsLoaded(
        notifications: notifications ?? this.notifications,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
        page: page ?? this.page,
        loadMoreError: loadMoreError,
      );
}

final class NotificationsError extends NotificationsState {
  final String message;
  NotificationsError(this.message);
}
