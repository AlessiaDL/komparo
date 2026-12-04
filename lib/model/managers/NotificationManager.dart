
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationManager{

  final messaging = FirebaseMessaging.instance;
  String? _fid;
  StreamSubscription<String>? _registeredSubscription;
  StreamSubscription<String>? _unregisteredSubscription;


  Future<void> init() async{
    _registeredSubscription = messaging.onRegistered.listen(
      setRegisteredFid,
    );

    _unregisteredSubscription = messaging.onUnregistered
        .listen(setUnregisteredFid);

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
  await messaging.register();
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
  }




}