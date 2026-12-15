import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/register_page.dart';
import 'package:komparo/UI/pages/reset_password_page.dart';
import 'package:komparo/UI/support/log_in_result_message.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/support/log_in_result.dart';

class EmailLoginPage extends StatefulWidget {

  final void Function(String email, String password)? onSignIn;



  const EmailLoginPage({
    super.key,
    this.onSignIn,
  });

  @override
  State<EmailLoginPage> createState() => _EmailLoginPageState();
}

class _EmailLoginPageState extends State<EmailLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Inserisci la tua email';
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    return valid ? null : 'Inserisci un\'email valida';
  }

  String? _validatePassword(String? value) =>
      (value ?? '').isEmpty ? 'Inserisci la tua password' : null;

  Future<void> _signIn() async{
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    final result = await AuthenticationManager().signInWithEmailAndPassword(_emailController.text.trim(), _passwordController.text);
    if (!mounted) return;
    setState(()=>_isLoading=false);
    if (result == LogInResult.logged) {
      Navigator.of(context).popUntil((route)=>route.isFirst);
    } else {
      _showMessage(logInResultMessage(context, result));
    }
  }

  void _forgotPassword() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const ResetPassword()));
  }

  void _signUp() {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: [
              const SizedBox(height: 24),
              Image.asset(
                'assets/images/logo.png',
                height: 160,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 28),
              Text(
                'Bentornato!',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'si torna a komparare!',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _emailController,
                validator: _validateEmail,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.mail_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                validator: _validatePassword,
                obscureText: _obscure,
                autofillHints: const [AutofillHints.password],
                onFieldSubmitted: (_) => _signIn(),
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: _obscure ? 'Mostra password' : 'Nascondi password',
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),

              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TextButton(
                    onPressed: _forgotPassword,
                    child: const Text('Password dimenticata?'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _isLoading ? null : _signIn,
                  child: const Text('Accedi'),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Non hai un account?',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                  TextButton(onPressed: _signUp, child: const Text('Registrati')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
