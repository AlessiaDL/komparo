import 'package:flutter/material.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';

class FavoriteButton extends StatefulWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late String _userId;
  late Stream<bool> _isFavoriteStream;

  @override
  void initState() {
    super.initState();
    _userId = AuthenticationManager().currentUser!.uid;
    _isFavoriteStream = DatabaseManager().watchIsFavorite(_userId, widget.productId);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onHeartPressed(bool isFavorite) async {
    await DatabaseManager().toggleFavorite(_userId, widget.productId, isFavorite);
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
