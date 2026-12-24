import 'package:firebase_auth/firebase_auth.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<User?> authState(Ref ref) {
  return AuthenticationManager().userChanges();
}

@riverpod
String? userId(Ref ref) {
  final user = ref.watch(authStateProvider).value;
  return user?.uid;
}

@riverpod
String username(Ref ref) {
  ref.watch(authStateProvider);
  return AuthenticationManager().username;
}

@riverpod
String? userEmail(Ref ref) {
  ref.watch(authStateProvider);
  return AuthenticationManager().email;
}
