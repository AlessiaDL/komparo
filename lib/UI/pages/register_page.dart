import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:komparo/UI/support/log_in_result_message.dart';
import 'package:komparo/config/links.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/support/log_in_result.dart';
import 'package:url_launcher/url_launcher.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _usernamePattern = RegExp(r'^[A-Za-z0-9._]{3,20}$');
  static const _minStrength = 3;
  static final _privacyUrl = Uri.parse(privacyPolicyUrl);
  bool _isLoading = false;
  late final _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacy;

  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  String _password = '';
  bool _agreed = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  Future<void> _openPrivacy() async {
    final opened = await launchUrl(_privacyUrl, mode: LaunchMode.externalApplication);
    if (!opened && mounted) _showMessage('Impossibile aprire il link');
  }

  String get _username => _usernameController.text.trim();
  bool get _usernameValid => _usernamePattern.hasMatch(_username);

  String get _email => _emailController.text.trim();
  bool get _emailValid => _emailPattern.hasMatch(_email);

  bool get _canSubmit =>
      _usernameValid &&
          _emailValid &&
          _strength >= _minStrength &&
          _agreed;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit() async {
    setState(()=> _isLoading=true);
    final result = await AuthenticationManager().createUserWithEmailAndPassword(_username, _email, _password);
    if (!mounted) return;
    setState(() => _isLoading=false);
    if (result == LogInResult.logged) {
      Navigator.of(context).popUntil((route)=>route.isFirst);
    } else {
      _showMessage(logInResultMessage(context, result));
    }
  }

  int get _strength {
    var score = 0;
    if (_password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(_password)) score++;
    if (RegExp(r'[0-9]').hasMatch(_password)) score++;
    if (RegExp(r'[!@#$%^&*]').hasMatch(_password)) score++;
    return score;
  }

  static const _labels = ['Troppo debole', 'Debole', 'Discreta', 'Buona', 'Forte'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = [
      scheme.error,
      scheme.error,
      Colors.orange,
      Colors.amber,
      Colors.green,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Crea account')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 180,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 16),
          Text('Komparo, scegli e risparmi!',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          TextField(
            controller: _usernameController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Username',
              prefixIcon: const Icon(Icons.person_outline),
              border: const OutlineInputBorder(),
              errorText: _username.isEmpty || _usernameValid
                  ? null
                  : 'Da 3 a 20 caratteri: lettere, numeri, punto e trattino basso',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Email',
              prefixIcon: const Icon(Icons.mail_outline),
              border: const OutlineInputBorder(),
              errorText: _email.isEmpty || _emailValid
                  ? null
                  : 'Inserisci un indirizzo email valido',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            obscureText: true,
            onChanged: (v) => setState(() => _password = v),
            decoration: const InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(4, (i) {
              final active = i < _strength;
              return Expanded(
                child: Container(
                  height: 6,
                  margin: EdgeInsets.only(right: i < 3 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: active ? colors[_strength] : scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 6),
          Text(
              'Sicurezza: ${_labels[_strength]}'
                  '${_strength < _minStrength ? ' (serve almeno ${_labels[_minStrength]})' : ''}',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 12),
          CheckboxListTile(
            value: _agreed,
            onChanged: (v) => setState(() => _agreed = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: Text.rich(
              TextSpan(
                text: 'Accetto i Termini di servizio e l\'',
                children: [
                  TextSpan(
                    text: 'Informativa sulla privacy',
                    style: TextStyle(
                      color: scheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: _privacyRecognizer,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: _canSubmit && !_isLoading ? _submit : null,
              child: const Text('Crea account'),
            ),
          ),
        ],
      ),
    );
  }
}

