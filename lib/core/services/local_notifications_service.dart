import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';


@pragma('vm:entry-point')
class LocalNotificationService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static StreamController<NotificationResponse> streamController =
  StreamController<NotificationResponse>.broadcast();

  static void onTap(NotificationResponse notificationResponse) {
    streamController.add(notificationResponse);
  }

  static Future<void> init() async {
    try {
      const AndroidInitializationSettings androidInitializationSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

      const DarwinInitializationSettings iosInitializationSettings =
      DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
        defaultPresentSound: true,
        defaultPresentBadge: true,
        defaultPresentAlert: true,
      );

      const InitializationSettings initializationSettings =
      InitializationSettings(
        android: androidInitializationSettings,
        iOS: iosInitializationSettings,
      );

      await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: onTap,
        onDidReceiveBackgroundNotificationResponse: onTap,
      );

      if (kDebugMode) {
        log('🔔 LocalNotificationService initialized');
      }

      if (Platform.isAndroid) {
        await _createAndroidNotificationChannel();
      }
    } catch (e) {
      if (kDebugMode) {
        log('❌ Failed to initialize LocalNotificationService: $e');
      }
    }
  }

  static Future<void> _createAndroidNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel_v2',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      showBadge: true,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    if (kDebugMode) {
      log('🔔 Android notification channel v2 created with default system sound');
    }
  }

  static Future<void> showBasicNotification(RemoteMessage message) async {
    try {
      String? title = message.notification?.title ?? 'Notification';
      String? body = message.notification?.body ?? '';
      String? imageUrl;

      if (Platform.isAndroid) {
        imageUrl = message.notification?.android?.imageUrl;
      } else if (Platform.isIOS) {
        imageUrl = message.data['image'] ?? message.data['imageUrl'];
      }

      BigPictureStyleInformation? bigPictureStyleInformation;
      if (imageUrl != null && imageUrl.isNotEmpty) {
        try {
          final http.Response response = await http.get(Uri.parse(imageUrl));
          if (response.statusCode == 200) {
            bigPictureStyleInformation = BigPictureStyleInformation(
              ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes),
              ),
              largeIcon: ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes),
              ),
              contentTitle: title,
              summaryText: body,
            );
          }
        } catch (e) {
          if (kDebugMode) {
            log('❌ Failed to load notification image: $e');
          }
        }
      }

      AndroidNotificationDetails androidNotificationDetails;
      if (bigPictureStyleInformation != null && Platform.isAndroid) {
        androidNotificationDetails = AndroidNotificationDetails(
          'high_importance_channel_v2',
          'High Importance Notifications',
          channelDescription: 'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
          styleInformation: bigPictureStyleInformation,
        );
      } else {
        androidNotificationDetails = const AndroidNotificationDetails(
          'high_importance_channel_v2',
          'High Importance Notifications',
          channelDescription: 'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        );
      }

      const DarwinNotificationDetails iosNotificationDetails =
      DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails,
        iOS: iosNotificationDetails,
      );

      await flutterLocalNotificationsPlugin.show(
        0,
        title,
        body,
        notificationDetails,
        payload: jsonEncode(message.data),
      );

      if (kDebugMode) {
        log('🔔 Notification shown with default system sound: $title');
      }
    } catch (e) {
      if (kDebugMode) {
        log('❌ Failed to show notification: $e');
      }
    }
  }

  static Future<void> showNotification({
    required String title,
    required String body,
    String? imageUrl,
    Map<String, dynamic>? data,
  }) async {
    try {
      BigPictureStyleInformation? bigPictureStyleInformation;

      if (imageUrl != null && imageUrl.isNotEmpty) {
        try {
          final http.Response response = await http.get(Uri.parse(imageUrl));
          if (response.statusCode == 200) {
            bigPictureStyleInformation = BigPictureStyleInformation(
              ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes),
              ),
              largeIcon: ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes),
              ),
              contentTitle: title,
              summaryText: body,
            );
          }
        } catch (e) {
          if (kDebugMode) {
            log('❌ Failed to load notification image: $e');
          }
        }
      }

      AndroidNotificationDetails androidNotificationDetails;
      if (bigPictureStyleInformation != null && Platform.isAndroid) {
        androidNotificationDetails = AndroidNotificationDetails(
          'high_importance_channel_v2',
          'High Importance Notifications',
          channelDescription: 'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
          styleInformation: bigPictureStyleInformation,
        );
      } else {
        androidNotificationDetails = const AndroidNotificationDetails(
          'high_importance_channel_v2',
          'High Importance Notifications',
          channelDescription: 'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        );
      }

      const DarwinNotificationDetails iosNotificationDetails =
      DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails,
        iOS: iosNotificationDetails,
      );

      await flutterLocalNotificationsPlugin.show(
        0,
        title,
        body,
        notificationDetails,
        payload: data != null ? jsonEncode(data) : null,
      );

      if (kDebugMode) {
        log('🔔 Custom notification shown with default system sound: $title');
      }
    } catch (e) {
      if (kDebugMode) {
        log('❌ Failed to show custom notification: $e');
      }
    }
  }

  static Future<void> showFirebaseNotification(RemoteMessage message) async {
    await showBasicNotification(message);
  }

  static Future<void> showRadarAlert({
    required String title,
    required String body,
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'high_importance_channel_v2',
        'High Importance Notifications',
        channelDescription: 'This channel is used for important notifications.',
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
      );
      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
      );
      await flutterLocalNotificationsPlugin.show(
        9001,
        title,
        body,
        const NotificationDetails(android: androidDetails, iOS: iosDetails),
      );
    } catch (_) {}
  }
}