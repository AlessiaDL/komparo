import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'alerts_provider.g.dart';

@riverpod
Stream<List<Alert>> alerts(Ref ref) {
  final userId = ref.watch(userIdProvider);
  if (userId == null) return Stream.value([]);
  return DatabaseManager().watchAlerts(userId);
}

@riverpod
Alert? alert(Ref ref, String productId) {
  final alerts = ref.watch(alertsProvider).value ?? [];
  for (final alert in alerts) {
    if (alert.productId == productId) return alert;
  }
  return null;
}
