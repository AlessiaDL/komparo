import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/model/managers/authentication_manager.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = AuthenticationManager();

    return StreamBuilder(
      stream: auth.userChanges(),
      builder: (context, _) {
        final email = auth.isGuest ? null : auth.currentUser?.email;

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                auth.username,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              if (email != null && email.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  email,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => AuthenticationManager().signOut(),
                child: const Text('Esci'),
              ),
            ],
          ),
        );
      },
    );
  }
}
