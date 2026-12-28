import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/auth_provider.dart';
import '../../services/app_mode.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_buttons.dart';
import 'components/auth_layout.dart';

/// 12. Login (local demo — Firebase Auth in the next phase).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().signIn(_email.text, _password.text);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppConfig.isFirebase
                ? 'Welcome back.'
                : 'Welcome back — local demo profile loaded.',
          ),
        ),
      );
      goToProfile(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _google() async {
    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().signInWithGoogle();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Welcome to StillSpace.')));
      goToProfile(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      currentRoute: AppRoutes.login,
      image: AppImages.lakeDock,
      imageQuote: '“Slow down. Breathe.\nFind yourself again.”',
      title: 'Welcome back',
      subtitle: AppConfig.isFirebase
          ? 'Log in to continue your quiet practice — your journal '
                'and favorites are waiting for you.'
          : 'Log in to continue your quiet practice — your journal '
                'and favorites are waiting on this device.',
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthFields(
            formKey: _formKey,
            emailController: _email,
            passwordController: _password,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.forgotPassword, (r) => false),
              style: TextButton.styleFrom(foregroundColor: AppColors.forest),
              child: const Text('Forgot password?'),
            ),
          ),
          const SizedBox(height: 8),
          PrimaryButton(
            label: _busy ? 'Logging in…' : 'Log in',
            icon: Icons.login,
            onPressed: _busy ? null : _submit,
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: _busy ? null : _google,
            icon: const Icon(Icons.g_mobiledata, size: 24),
            label: const Text('Continue with Google'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.deepGreen,
              side: const BorderSide(color: AppColors.border),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const AuthFooterLink(
            text: 'New to StillSpace?',
            linkLabel: 'Create an account',
            route: AppRoutes.signup,
          ),
        ],
      ),
    );
  }
}
