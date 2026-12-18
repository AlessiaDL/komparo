import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationManager{

  final messaging = FirebaseMessaging.instance;
  String? _fid;
  StreamSubscription<String>? _registeredSubscription;
  StreamSubscription<String>? _unregisteredSubscription;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  StreamSubscription<RemoteMessage>? _foregroundSubscription;
  StreamSubscription<RemoteMessage>? _openedAppSubscription;
  static const _channel = const AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // title
  description:
  'This channel is used for important notifications.', // description
  importance: Importance.high,
  );

  NotificationManager._internal();
  static final NotificationManager _instance = NotificationManager._internal();
  factory NotificationManager() => _instance;



  Future<void> init() async{
    _registeredSubscription = messaging.onRegistered.listen(
      setRegisteredFid,
    );

    _unregisteredSubscription = messaging.onUnregistered
        .listen(setUnregisteredFid);



    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings initializationSettingsDarwin =
    DarwinInitializationSettings();

    final InitializationSettings initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsDarwin,);

    await flutterLocalNotificationsPlugin.initialize(settings: initializationSettings,
        onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
    >()
        ?.createNotificationChannel(_channel);

    void showFlutterNotification(RemoteMessage message) {
      print('foreground message received: ${message.messageId}');
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null && !kIsWeb) {
        flutterLocalNotificationsPlugin.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              _channel.id,
              _channel.name,
              channelDescription: _channel.description,

              icon: '@mipmap/ic_launcher',
            ),
          ),
        );
      }
    }

    _foregroundSubscription =
        FirebaseMessaging.onMessage.listen(showFlutterNotification);

    _openedAppSubscription =
        FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
          _handleNotificationTap(message.data['product_id']);
        });
    final RemoteMessage? initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage.data['product_id']);
    }
  final settings = await messaging.requestPermission(
  alert: true,
  announcement: false,
  badge: true,
  carPlay: false,
  criticalAlert: false,
  provisional: false,
  sound: true,
  );

  if (kDebugMode) {
  print('Permission granted: ${settings.authorizationStatus}');
  }
  if (await isEnabled()) {
    await messaging.register();
  }
  }

  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? true;
  }

  Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', enabled);
    if (enabled) {
      await messaging.register();
    } else {
      await messaging.unregister();
    }
  }

  void _handleNotificationTap(String? productId) {
    if (kDebugMode) {
      print('Notifica toccata. Product ID: $productId');
    }
    if (productId == null) return;
  }


  void setRegisteredFid(String fid) {
    if (kDebugMode) {
      print('FCM registered FID: $fid');
    }
      _fid = fid;
  }

  void setUnregisteredFid(String fid) {
    if (kDebugMode) {
      print('FCM unregistered FID: $fid');
    }
      if (_fid == fid) {
        _fid = null;
      }

  }

  void dispose() {
    _registeredSubscription?.cancel();
    _unregisteredSubscription?.cancel();
    _foregroundSubscription?.cancel();
    _openedAppSubscription?.cancel();
  }

  void onDidReceiveNotificationResponse(NotificationResponse response) {
    if (kDebugMode) {
      print('Notifica toccata. Payload: ${response.payload}');
    }
  }


}