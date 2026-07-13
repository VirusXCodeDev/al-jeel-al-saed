import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRemoteDatasource _datasource;

  NotificationsCubit(this._datasource) : super(NotificationsInitial());

  Future<void> fetchNotifications() async {
    emit(NotificationsLoading());
    try {
      final result = await _datasource.getNotifications(page: 1);
      emit(NotificationsLoaded(
        notifications: result.items,
        hasMore: result.page < result.totalPages,
        page: 1,
      ));
    } catch (e) {
      emit(NotificationsError(ApiError.messageFrom(e)));
    }
  }

  Future<void> loadMore() async {
    if (state is! NotificationsLoaded) return;
    final current = state as NotificationsLoaded;
    if (current.isLoadingMore || !current.hasMore) return;

    emit(current.copyWith(isLoadingMore: true));
    try {
      final nextPage = current.page + 1;
      final result = await _datasource.getNotifications(page: nextPage);
      if (!isClosed) {
        emit(current.copyWith(
          notifications: [...current.notifications, ...result.items],
          isLoadingMore: false,
          hasMore: nextPage < result.totalPages,
          page: nextPage,
        ));
      }
    } catch (e) {
      if (!isClosed && state is NotificationsLoaded) {
        emit((state as NotificationsLoaded).copyWith(isLoadingMore: false));
      }
    }
  }

  Future<void> markAsRead(String id) async {
    if (state is! NotificationsLoaded) return;
    final current = state as NotificationsLoaded;

    // Optimistic update
    emit(current.copyWith(
      notifications: current.notifications
          .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
          .toList(),
    ));

    try {
      await _datasource.markAsRead(id);
    } catch (_) {
      if (!isClosed) emit(current);
    }
  }

  Future<void> markAllAsRead() async {
    if (state is! NotificationsLoaded) return;
    final current = state as NotificationsLoaded;

    // Optimistic update
    emit(current.copyWith(
      notifications: current.notifications
          .map((n) => n.copyWith(isRead: true))
          .toList(),
    ));

    try {
      await _datasource.markAllAsRead();
    } catch (_) {
      if (!isClosed) emit(current);
    }
  }
}
