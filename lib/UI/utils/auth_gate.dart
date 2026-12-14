import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:komparo/UI/layout.dart';
import 'package:komparo/UI/pages/login_page.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (!snapshot.hasData) {
          return LoginPage();
        }

        return const Layout();
      },
    );
  }
}
