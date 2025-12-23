import 'package:drov/firebase_options.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

/// Handles receive notification from Firebase Cloud Messaging (FCM) system.
///
/// This module initializes FCM, registers the device for push notifications, sets up notification channels, and handles incoming messages.
/// The class use singleton pattern
class NotificationModule {
  NotificationModule._internal();

  static final NotificationModule _instance = NotificationModule._internal();
  static final _localNotificationPlugin1 = FlutterLocalNotificationsPlugin();
  static final _localNotificationPlugin2 = FlutterLocalNotificationsPlugin();
  static const _androidChannel1 = AndroidNotificationChannel(
    'max_importance_channel',

    /// --> id (also define in manifest)
    'Max Importance Notification',

    /// --> title
    description: "this channel is max priority",
    importance: Importance.max,
    playSound: true,
    showBadge: true,
    enableVibration: true,
    sound: RawResourceAndroidNotificationSound('notification'),
    enableLights: true,
  );
  static const _androidChannel2 = AndroidNotificationChannel(
    'high_importance_channel',

    /// --> id (also define in manifest)
    'High Importance Notification',

    /// --> title
    description: "this channel is high priority",
    importance: Importance.high,
    playSound: true,
    showBadge: true,
    enableVibration: true,
    sound: RawResourceAndroidNotificationSound('notification'),
    enableLights: true,
  );
  String? fcmToken;

  /// [onNotificationClicked] is assume as a callback because we need [context] when user tap on notification and
  /// We want to route him to [_notificationModel.target]. this is special for two type of app lifecycle: foreground and background
  /// Otherwise, if it was only for a state of the app that is terminated and a notification causes the app to run from the main function,
  /// We could have done this routing inside the MaterialApp initialRoute property.
  // static void Function(String)? onNotificationClicked;

  factory NotificationModule() {
    return _instance;
  }

  Future<void> init() async {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    final firebaseMessaging = FirebaseMessaging.instance;
    await firebaseMessaging.requestPermission();
    if (Platform.isIOS) {
      await FirebaseMessaging.instance.requestPermission(provisional: true);
      final apnsToken = await firebaseMessaging.getAPNSToken();
      if (apnsToken != null) {
        fcmToken = await firebaseMessaging.getToken();
      }else {
        await Future<void>.delayed(const Duration(seconds: 3,));
        final apnsToken = await firebaseMessaging.getAPNSToken();
        if (apnsToken != null) {
          fcmToken = await firebaseMessaging.getToken();
        }
      }
    } else {
      fcmToken = await firebaseMessaging.getToken();
    }
    debugPrint("FCM TOKEN: $fcmToken");
    initPushNotification();
    initLocalNotification();
  }

  Future<void> initLocalNotification() async {
    // Enhanced iOS initialization settings
    final ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      // requestCriticalPermission: false,
      // requestProvisionalPermission: false,

      notificationCategories: [
        DarwinNotificationCategory(
          'NOTIFICATION_CATEGORY',
          // actions: <DarwinNotificationAction>[
          //   DarwinNotificationAction.plain('view_details', 'View Details'),
          //   DarwinNotificationAction.plain('dismiss', 'Dismiss'),
          // ],
          options: <DarwinNotificationCategoryOption>{
            DarwinNotificationCategoryOption.hiddenPreviewShowTitle,
          },
        ),
      ],
    );

    const android = AndroidInitializationSettings('launch_background');
    final settings = InitializationSettings(android: android, iOS: ios);

    await _localNotificationPlugin1.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) async {
        try {
          if (details.payload != null) {
            final message = RemoteMessage.fromMap(jsonDecode(details.payload!));
            await _handleMessage(message);
          }
        } catch (e) {
          print('Error handling notification response: $e');
        }
      },
    );

    await _localNotificationPlugin2.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) async {
        try {
          if (details.payload != null) {
            final message = RemoteMessage.fromMap(jsonDecode(details.payload!));
            await _handleMessage(message);
          }
        } catch (e) {
          print('Error handling notification response: $e');
        }
      },
    );

    final platform1 =
        _localNotificationPlugin1.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    final platform2 =
        _localNotificationPlugin2.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await platform1?.createNotificationChannel(_androidChannel1);
    await platform2?.createNotificationChannel(_androidChannel2);

    // iOS-specific setup
    if (Platform.isIOS) {
      await _requestIOSPermissions();
    }
  }

  // Handler for iOS local notifications (older iOS versions)
  Future<void> onDidReceiveLocalNotification(
    int id,
    String? title,
    String? body,
    String? payload,
  ) async {
    try {
      if (payload != null) {
        final message = RemoteMessage.fromMap(jsonDecode(payload));
        await _handleMessage(message);
      }
    } catch (e) {
      print('Error handling iOS local notification: $e');
    }
  }

  // Request iOS-specific permissions
  Future<void> _requestIOSPermissions() async {
    final iosPlatform =
        _localNotificationPlugin1.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();

    if (iosPlatform != null) {
      await iosPlatform.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
        critical: false,
        provisional: false,
      );
    }
  }

  Future<void> initPushNotification() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
            alert: true, badge: true, sound: true);
    FirebaseMessaging.instance.getInitialMessage().then(_handleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    // FirebaseMessaging.onBackgroundMessage(_handleMessage);
    FirebaseMessaging.onMessage.listen((message) async {
      if (message.notification == null) return;
      String? channel = message.notification?.android?.channelId;

      // Fixed: Use message.notification!.title instead of undefined 'notif'
      String? notificationTitle = message.notification!.title;

      if (channel == 'max_importance_channel' || channel == null) {
        print('bbbbbbbbbbbbbbb');
        _localNotificationPlugin1.show(
            message.notification.hashCode,
            message.notification!.title,
            message.notification!.body!,
            NotificationDetails(
              android: AndroidNotificationDetails(
                _androidChannel1.id,
                _androidChannel1.name,
                channelDescription: _androidChannel1.description,
                importance: Importance.max,
                playSound: true,
                channelShowBadge: true,
                icon: 'launch_background',
              ),
              iOS: DarwinNotificationDetails(
                presentAlert: true,
                presentBadge: true,
                presentSound: true,
                // sound: 'notification.aiff', // Changed to standard notification sound
                // badgeNumber: 1,
                subtitle: notificationTitle,
                threadIdentifier: 'notifications',
                categoryIdentifier: 'NOTIFICATION_CATEGORY',
                interruptionLevel: InterruptionLevel.active,
              ),
            ),
            payload: jsonEncode(message.toMap()));
      } else if (channel == 'high_importance_channel') {
        _localNotificationPlugin1.show(
            message.notification.hashCode,
            message.notification!.title,
            message.notification!.body!,
            NotificationDetails(
              android: AndroidNotificationDetails(
                _androidChannel1.id,
                _androidChannel1.name,
                channelDescription: _androidChannel1.description,
                importance: Importance.high,
                playSound: true,
                channelShowBadge: true,
                icon: 'launch_background',
              ),
              iOS: DarwinNotificationDetails(
                presentAlert: true,
                presentBadge: true,
                presentSound: true,
                // sound: 'notification.aiff',
                // badgeNumber: 1,
                subtitle: notificationTitle,
                threadIdentifier: 'notifications',
                categoryIdentifier: 'NOTIFICATION_CATEGORY',
                interruptionLevel: InterruptionLevel.active,
              ),
            ),
            payload: jsonEncode(message.toMap()));
      }
    });
  }

  /// This will execute each time user tap on the notification
  @pragma('vm:entry-point')
  Future<void> _handleMessage(RemoteMessage? remoteSMS) async {
    if (remoteSMS == null) return;
    final String? url = remoteSMS.data['Url'];
    if (url != null && url != '') {
      Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }
}
