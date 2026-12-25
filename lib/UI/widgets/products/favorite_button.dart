import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  void _showMessage(ScaffoldMessengerState messenger, String message) {
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onHeartPressed(BuildContext context, WidgetRef ref, bool isFavorite) async {
    final messenger = ScaffoldMessenger.of(context);
    final userId = ref.read(userIdProvider)!;
    await DatabaseManager().toggleFavorite(userId, productId, isFavorite);
    if (isFavorite) {
      _showMessage(messenger, 'Rimosso dai preferiti');
    } else {
      _showMessage(messenger, 'Aggiunto ai preferiti');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final isFavorite = ref.watch(isFavoriteProvider(productId));

    return IconButton(
      tooltip: isFavorite ? 'Rimuovi dai preferiti' : 'Aggiungi ai preferiti',
      style: IconButton.styleFrom(backgroundColor: scheme.surfaceContainerHighest),
      onPressed: () => _onHeartPressed(context, ref, isFavorite),
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? scheme.error : scheme.onSurfaceVariant,
      ),
    );
  }
}
