import 'dart:convert';
import 'dart:typed_data';

import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/support/avatar_reference.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'avatar_provider.g.dart';

@riverpod
Stream<AvatarReference?> avatar(Ref ref) {
  final userId = ref.watch(userIdProvider);
  if (userId == null) return Stream.value(null);
  return DatabaseManager().avatarReferenceStream(userId);
}

@riverpod
Uint8List? avatarPhoto(Ref ref) {
  final avatarReference = ref.watch(avatarProvider).value;
  if (avatarReference == null) return null;
  return base64Decode(avatarReference.photo);
}
