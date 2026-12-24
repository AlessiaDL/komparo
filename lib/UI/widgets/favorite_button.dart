import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/providers/auth_provider.dart';

class FavoriteButton extends ConsumerStatefulWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  ConsumerState<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends ConsumerState<FavoriteButton> {
  late Stream<bool> _isFavoriteStream;

  @override
  void initState() {
    super.initState();
    final userId = ref.read(userIdProvider)!;
    _isFavoriteStream = DatabaseManager().watchIsFavorite(userId, widget.productId);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onHeartPressed(bool isFavorite) async {
    final userId = ref.read(userIdProvider)!;
    await DatabaseManager().toggleFavorite(userId,widget.productId, isFavorite);
    if (!mounted) {
      return;
    }
    if (isFavorite) {
      _showMessage('Rimosso dai preferiti');
    } else {
      _showMessage('Aggiunto ai preferiti');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return StreamBuilder<bool>(
      stream: _isFavoriteStream,
      builder: (context, snapshot) {
        final isFavorite = snapshot.data ?? false;
        return IconButton(
          tooltip: isFavorite ? 'Rimuovi dai preferiti' : 'Aggiungi ai preferiti',
          style: IconButton.styleFrom(backgroundColor: scheme.surfaceContainerHighest),
          onPressed: () => _onHeartPressed(isFavorite),
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? scheme.error : scheme.onSurfaceVariant,
          ),
        );
      },
    );
  }
}
