import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:tapeit12/util/app_constants/app_constants.dart';
import 'package:tapeit12/util/helper/sharepreference_class.dart';
import 'package:uuid/uuid.dart';

/// ------------------------------------------------------------
/// ✅ Top-level background handler — required by Firebase
/// ------------------------------------------------------------
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log("📩 [Background] Title: ${message.notification?.title ?? ''}");
  log("📩 [Background] Body: ${message.notification?.body ?? ''}");
  log("📩 [Background] Data: ${message.data}");
}

/// ------------------------------------------------------------
/// ✅ NotificationService Class
/// ------------------------------------------------------------
class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: "Used for important notifications",
    importance: Importance.max,
  );

  final _localNotification = FlutterLocalNotificationsPlugin();

  /// ------------------------------------------------------------
  /// Handle messages when app is opened or launched from notification
  /// ------------------------------------------------------------
  void handleMessage(RemoteMessage? message) {
    if (message == null) return;
    log("📨 Notification clicked → ${message.data}");
  }

  /// ------------------------------------------------------------
  /// Initialize local notifications
  /// ------------------------------------------------------------
  Future<void> initLocalNotification() async {
    const ios = DarwinInitializationSettings();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android, iOS: ios);

    await _localNotification.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) {
        try {
          final payload = response.payload;
          if (payload != null) {
            final data = jsonDecode(payload) as Map<String, dynamic>;

            // Create RemoteMessage manually
            final remoteMessage = RemoteMessage(
              data: data,
              notification: RemoteNotification(
                title: data['title']?.toString(),
                body: data['body']?.toString(),
              ),
              from: data['from']?.toString() ?? 'google.com',
              messageId: data['messageId']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
              sentTime: DateTime.now(),
              collapseKey: data['collapseKey']?.toString(),
            );

            handleMessage(remoteMessage);
          }
        } catch (e) {
          log("⚠️ Error decoding payload: $e");
        }
      },
    );

    final platform = _localNotification.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await platform?.createNotificationChannel(_androidChannel);
  }

  /// ------------------------------------------------------------
  /// Initialize Firebase push notification logic
  /// ------------------------------------------------------------
  Future<void> initPushNotification() async {
    // Configure presentation options for iOS foreground notifications
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Handle notification when the app is launched from a terminated state
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    // When the app is opened from a background notification
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    // Foreground messages
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;

      if (notification != null) {
        // Create unique notification ID
        int notificationId = DateTime.now().millisecondsSinceEpoch.remainder(100000);

        // Prepare payload data
        final payloadData = {
          ...message.data,
          'title': notification.title,
          'body': notification.body,
          'messageId': message.messageId ?? notificationId.toString(),
          'from': message.from,
          'sentTime': DateTime.now().toIso8601String(),
        };

        // Show local notification - FIXED VERSION
        _localNotification.show(
          notificationDetails:  NotificationDetails( // notificationDetails parameter
            android: AndroidNotificationDetails(
              _androidChannel.id,
              _androidChannel.name,
              channelDescription: _androidChannel.description,
              icon: '@mipmap/ic_launcher',
              importance: Importance.max,
              priority: Priority.high,
              playSound: true,
              enableVibration: true,
            ),
            iOS: const DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
            ),
          ),
          payload: jsonEncode(payloadData), id: notificationId, // payload named parameter
        );
      }
    });
  }

  /// ------------------------------------------------------------
  /// Initialize Notification service — called from main()
  /// ------------------------------------------------------------
  Future<void> initNotification() async {
    try {
      // Initialize Firebase if not already initialized
      try {
        await Firebase.initializeApp();
      } catch (e) {
        log("⚠️ Firebase might already be initialized: $e");
      }

      // Request permission
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // Get FCM token and device ID
      String? fcmToken = await _firebaseMessaging.getToken();

      final deviceInfo = DeviceInfoPlugin();
      String? deviceId;

      if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceId = iosInfo.identifierForVendor;
      } else {
        final androidInfo = await deviceInfo.androidInfo;
        deviceId = androidInfo.id;
      }

      deviceId ??= const Uuid().v4(); // fallback unique ID

      // Save locally
      await SharedPreferencesClass.setValue(
          AppConstants.kKeyDeviceID, deviceId);

      if (fcmToken != null) {
        await SharedPreferencesClass.setValue(
            AppConstants.kKeyFCMToken, fcmToken);
      }

      log("✅ FCM Token: $fcmToken");
      log("✅ Device ID: $deviceId");

      // Setup token refresh listener
      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        log("🔄 FCM Token refreshed: $newToken");
        SharedPreferencesClass.setValue(AppConstants.kKeyFCMToken, newToken);
      });

      // Setup background message handler
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (e) {
      log("❌ Error initializing notifications: $e");
    }

    // Initialize listeners
    await initLocalNotification();
    await initPushNotification();
  }

  /// ------------------------------------------------------------
  /// Get current FCM token
  /// ------------------------------------------------------------
  Future<String?> getFCMToken() async {
    return await _firebaseMessaging.getToken();
  }

  /// ------------------------------------------------------------
  /// Subscribe to a topic
  /// ------------------------------------------------------------
  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
    log("✅ Subscribed to topic: $topic");
  }

  /// ------------------------------------------------------------
  /// Unsubscribe from a topic
  /// ------------------------------------------------------------
  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
    log("✅ Unsubscribed from topic: $topic");
  }
}