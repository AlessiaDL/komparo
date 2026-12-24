import 'package:komparo/model/managers/notification_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_provider.g.dart';

@Riverpod(keepAlive: true)
class NotificationsEnabled extends _$NotificationsEnabled {
  @override
  bool build() {
    _load();
    return true;
  }

  Future<void> _load() async {
    state = await NotificationManager().isEnabled();
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await NotificationManager().setEnabled(enabled);
  }
}
