import 'package:flutter/material.dart';
import 'package:komparo/model/managers/authentication_manager.dart';

class ChangeEmailPage extends StatelessWidget {

  final VoidCallback? onOpenEmailApp;


  final VoidCallback? onResendEmail;


  const ChangeEmailPage({super.key, this.onOpenEmailApp, this.onResendEmail});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.mark_email_unread_outlined,
                    size: 60, color: scheme.onPrimaryContainer),
              ),
            ),
            Text.rich(
              TextSpan(
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
                children: [
                  const TextSpan(text: 'La tua mail attuale è '),
                  TextSpan(
                      text: AuthenticationManager().email,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const TextSpan(text: 'Puoi cambiare la tua email in qualsiasi momento da questa pagina.'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            Text('Cambia indirizzo email',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: onOpenEmailApp ??
                        () => _showDemo(context, 'Opening email app (demo)'),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open email app'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Didn't get it?",
                    style: TextStyle(color: scheme.onSurfaceVariant)),
                TextButton(
                    onPressed: onResendEmail ??
                            () => _showDemo(context, 'Verification email sent (demo)'),
                    child: const Text('Resend email')),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

void _showDemo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

