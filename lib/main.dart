import 'package:flutter/material.dart';
import 'package:komparo/UI/App.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:komparo/model/managers/NotificationManager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final notificationManager = NotificationManager();
  await notificationManager.init();

  runApp(const App());


}

