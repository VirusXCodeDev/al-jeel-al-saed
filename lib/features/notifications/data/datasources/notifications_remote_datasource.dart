import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/notification_model.dart';

class NotificationsRemoteDatasource {
  final ApiService _api;
  NotificationsRemoteDatasource(this._api);

  Future<NotificationsPage> getNotifications({
    bool? isRead,
    int page = 1,
    int limit = 20,
  }) async {
    final params = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (isRead != null) 'isRead': isRead,
    };
    final response = await _api.get(
      NotificationsEndpoints.list,
      queryParameters: params,
    ) as Map<String, dynamic>;
    return NotificationsPage.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<void> markAsRead(String id) async {
    await _api.patch(NotificationsEndpoints.markRead(id));
  }

  Future<void> markAllAsRead() async {
    await _api.patch(NotificationsEndpoints.markAllRead);
  }
}
