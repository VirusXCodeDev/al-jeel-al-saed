import 'dart:developer';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'; // إضافة هذا الاستيراد
import '../../../core/helpers/cache_helper.dart';
import 'local_notifications_service.dart';


@pragma('vm:entry-point')
class PushNotificationsService {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? fcmToken;

  static Future<void> init() async {
    try {
      await LocalNotificationService.init();

      final NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('🔔 Notification permission status: ${settings.authorizationStatus}', name: 'FCM');
      }

      await messaging.getToken().then((value) async {
        if (value != null) {
          fcmToken = value;

          // ✅ حفظ التوكن في SharedPreferences
          await CacheHelper.saveFcmToken(value);

          // ✅ فقط في وضع التصحيح
          if (kDebugMode) {
            log('🎯 FCM Token: $value', name: 'FCM');
          }
        } else {
          // ✅ فقط في وضع التصحيح
          if (kDebugMode) {
            log('❌ FCM Token is null', name: 'FCM');
          }
        }
      });

      messaging.onTokenRefresh.listen((newToken) async {
        fcmToken = newToken;

        // ✅ تحديث التوكن في SharedPreferences
        await CacheHelper.saveFcmToken(newToken);

        // ✅ فقط في وضع التصحيح
        if (kDebugMode) {
          log('🔄 FCM Token Refreshed: $newToken', name: 'FCM');
        }
      });

      // 4. معالج الخلفية
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // 5. معالج الواجهة الأمامية
      _handleForegroundMessage();

      // 6. الاشتراك في موضوع (اختياري)
      try {
        await messaging.subscribeToTopic('all');
        // ✅ فقط في وضع التصحيح
        if (kDebugMode) {
          log('✅ Subscribed to topic "all"', name: 'FCM');
        }
      } catch (e) {
        // ✅ فقط في وضع التصحيح
        if (kDebugMode) {
          log('❌ Failed to subscribe to topic: $e', name: 'FCM');
        }
      }
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Failed to initialize PushNotificationsService: $e', name: 'FCM');
      }
    }
  }

  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    try {
      await Firebase.initializeApp();
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('📨 Background Message Received: ${message.messageId}', name: 'FCM');
      }
      await LocalNotificationService.showFirebaseNotification(message);
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Error in background handler: $e', name: 'FCM');
      }
    }
  }

  static void _handleForegroundMessage() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('📩 Foreground Message Received', name: 'FCM');
      }

      try {
        if (Platform.isIOS) {
          await messaging.setForegroundNotificationPresentationOptions(
            alert: true,
            badge: true,
            sound: true,
          );

          // نعرض محلي فقط إذا في صورة (للتحكم الكامل)
          String? imageUrl = message.data['image'] ?? message.data['imageUrl'];
          if (imageUrl != null && imageUrl.isNotEmpty) {
            await LocalNotificationService.showFirebaseNotification(message);
          }
          // وإلا Firebase يعرض الإشعار تلقائيًا مع صوت النظام
        } else {
          // Android → نعرض محلي دائمًا للتحكم
          await LocalNotificationService.showFirebaseNotification(message);
        }
      } catch (e) {
        // ✅ فقط في وضع التصحيح
        if (kDebugMode) {
          log('❌ Error handling foreground message: $e', name: 'FCM');
        }
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('📲 Notification opened while app was in background', name: 'FCM');
      }
      // أضف منطق التنقل هنا إذا أردت
    });
  }

  static Future<void> showCustomNotification({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      await LocalNotificationService.showNotification(
        title: title,
        body: body,
        data: data,
      );
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('🔔 Custom notification shown with default system sound: $title', name: 'FCM');
      }
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Failed to show custom notification: $e', name: 'FCM');
      }
    }
  }

  static Future<String?> getFcmToken() async {
    try {
      if (fcmToken == null) {
        fcmToken = await messaging.getToken();
      }
      return fcmToken;
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Failed to get FCM token: $e', name: 'FCM');
      }
      return null;
    }
  }

  static Future<void> subscribeToTopic(String topic) async {
    try {
      await messaging.subscribeToTopic(topic);
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('✅ Subscribed to topic: $topic', name: 'FCM');
      }
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Failed to subscribe to topic $topic: $e', name: 'FCM');
      }
    }
  }

  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await messaging.unsubscribeFromTopic(topic);
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('✅ Unsubscribed from topic: $topic', name: 'FCM');
      }
    } catch (e) {
      // ✅ فقط في وضع التصحيح
      if (kDebugMode) {
        log('❌ Failed to unsubscribe from topic $topic: $e', name: 'FCM');
      }
    }
  }
}