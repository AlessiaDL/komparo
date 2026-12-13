import 'package:flutter/material.dart';

class FavoriteButton extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const FavoriteButton({super.key, this.initialValue = false, this.onChanged});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _hearted = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _hearted ? 'Remove from favorites' : 'Add to favorites',
      icon: Icon(
        _hearted ? Icons.favorite : Icons.favorite_border,
        color: _hearted ? Colors.red : null,
      ),
      onPressed: () {
        setState(() => _hearted = !_hearted);
        widget.onChanged?.call(_hearted);
      },
    );
  }
}
