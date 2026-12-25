import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorites_provider.g.dart';

@riverpod
Stream<List<Favorite>> favorites(Ref ref) {
  final userId = ref.watch(userIdProvider);
  if (userId == null) return Stream.value([]);
  return DatabaseManager().watchFavorites(userId);
}

@riverpod
bool isFavorite(Ref ref, String productId) {
  final favorites = ref.watch(favoritesProvider).value ?? [];
  return favorites.any((favorite) => favorite.productId == productId);
}
