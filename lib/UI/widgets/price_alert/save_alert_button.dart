import 'package:flutter/material.dart';

class SaveAlertButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SaveAlertButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.inverseSurface,
        foregroundColor: scheme.onInverseSurface,
        minimumSize: const Size(double.infinity, 52),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 15,
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_active, color: scheme.secondary),
          const SizedBox(width: 8),
          const Flexible(
            child: Text(
              'Attiva avviso',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
