import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/model/managers/authentication_manager.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () => AuthenticationManager().signOut(),
        child: const Text('Esci'),
      )

    );
  }
}
