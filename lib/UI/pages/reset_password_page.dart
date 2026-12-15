import 'package:flutter/material.dart';
import 'package:komparo/UI/support/log_in_result_message.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/support/log_in_result.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _emailController = TextEditingController();
  String? _emailError;
  bool _sent = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final email = _emailController.text.trim();
    if (!_emailPattern.hasMatch(email)) {
      setState(() => _emailError = 'Inserisci un indirizzo email valido');
      return;
    }
    setState(() => _isLoading = true);
    final result = await AuthenticationManager().resetPassword(email);
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _sent = result == LogInResult.logged;
      _emailError = _sent ? null : logInResultMessage(context, result);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _sent
              ? [
            const Spacer(),
            Icon(Icons.mark_email_read_outlined,
                size: 72, color: scheme.primary),
            const SizedBox(height: 20),
            Text('Controlla la tua casella di posta',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(
              'Abbiamo mandato una mail ${_emailController.text.trim()}. Clicca il link per continuare la procedura di reset password',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => setState(() => _sent = false),
              child: const Text('Usa una mail differente'),
            ),
          ]
              : [
            const Spacer(),
            Icon(Icons.password_rounded, size: 64, color: scheme.primary),
            const SizedBox(height: 20),
            Text('Reset password',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Digita la tua email e ti invieremo una mail di reset password',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 28),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              onChanged: (_) {
                if (_emailError != null) {
                  setState(() => _emailError = null);
                }
              },
              decoration: InputDecoration(
                labelText: 'Indirizzo email',
                prefixIcon: const Icon(Icons.mail_outline),
                border: const OutlineInputBorder(),
                errorText: _emailError,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _isLoading ? null : _send,
                icon: const Icon(Icons.send_outlined),
                label: const Text('Invia mail di reset'),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
