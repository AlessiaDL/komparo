import 'package:komparo/model/managers/notification_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_provider.g.dart';

@Riverpod(keepAlive: true)
class NotificationsEnabled extends _$NotificationsEnabled {
  @override
  Future<bool> build() => NotificationManager().isEnabled();

  Future<void> setEnabled(bool enabled) async {
    final previous = state;
    state = AsyncData(enabled);
    try {
      await NotificationManager().setEnabled(enabled);
    } catch (_) {
      state = previous;
    }
  }
}
