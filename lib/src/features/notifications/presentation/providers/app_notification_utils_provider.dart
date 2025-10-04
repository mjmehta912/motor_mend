import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_notification_utils_provider.g.dart';

class AppNotificationsUtils {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> getFCMToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      return null;
    }
  }

  Future<void> init() async {
    await handleIntiMessage();
    await setupInteractedMessage();
    await handleForegroundNotification();
  }

  Future<void> handleIntiMessage() async {
    await FirebaseMessaging.instance.requestPermission();

    final message = await FirebaseMessaging.instance.getInitialMessage();

    if (message == null) return;
  }

  Future<void> setupInteractedMessage() async {
    await enableIOSNotifications();
    await registerNotificationListeners();
  }

  Future<void> handleForegroundNotification() async {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});
  }

  Future<void> registerNotificationListeners() async {
    final channel = androidNotificationChannel();
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_stat_notification_badge');
    const iOSSettings = DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initSettings,
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage? message) {
      final notification = message!.notification;
      final android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              styleInformation: const BigTextStyleInformation(''),
            ),
          ),
        );
      }
    });
  }

  Future<void> enableIOSNotifications() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  AndroidNotificationChannel androidNotificationChannel() =>
      const AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // title
        importance: Importance.max,
      );
}

@riverpod
class AppNotificationUtilsProvider extends _$AppNotificationUtilsProvider {
  @override
  AppNotificationsUtils build() {
    return AppNotificationsUtils();
  }
}
