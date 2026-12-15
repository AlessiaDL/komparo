import 'package:flutter/material.dart';
import 'package:komparo/UI/support/log_in_result_message.dart';
import 'package:komparo/model/support/log_in_result.dart';
import 'package:komparo/UI/app.dart';
import 'package:komparo/UI/pages/register_page.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/UI/pages/email_login_page.dart';
class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading=false;
  Future<void> _signInAsGuest() async{
    setState(() => _isLoading=true);
    final result = await AuthenticationManager().signInAsGuest();
    if (!mounted) return;
    setState(()=> _isLoading=false);
    if (result != LogInResult.logged) {
      _showDemo(context, logInResultMessage(context, result));
    }
  }

  Future<void> _signInWithGoogle() async{
    setState(() => _isLoading=true);
    final result = await AuthenticationManager().signInWithGoogle();
    if (!mounted) return;
    setState(()=> _isLoading=false);
    if (result != LogInResult.logged) {
      _showDemo(context, logInResultMessage(context, result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;




    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const Spacer(),
              Image.asset('assets/images/logo.png', height: 96, fit: BoxFit.contain),
              const SizedBox(height: 20),
              Text('Registrati a Komparo!',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Scegli come vuoi continuare',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 36),
              _SocialButton(
                icon: Icons.g_mobiledata_rounded,
                label: 'Continua con Google',
                onTap:_isLoading ? null : _signInWithGoogle,
              ),
              const SizedBox(height: 12),
              _SocialButton(
                icon: Icons.mail_outline,
                label: 'Continua con email',
                onTap: _isLoading ? null : () => Navigator.push(context,MaterialPageRoute(builder: (context) => const EmailLoginPage())),
              ),
              const SizedBox(height: 12),
              _SocialButton(
                icon: Icons.person_4_outlined,
                label: 'Continua come ospite',
                onTap: _isLoading ? null : _signInAsGuest,
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('oppure',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed:
                _isLoading ? null : () => Navigator.push(context,MaterialPageRoute(builder: (context) => const RegisterPage())),
                style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: const Text('Crea un nuovo account'),

              ),

              const Spacer(),
              if (_isLoading) const Center(child: CircularProgressIndicator()),

              Text(
                'Continuando accetti i Termini di servizio e l\'Informativa sulla privacy.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _SocialButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 26),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}

void _showDemo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
