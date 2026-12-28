import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/auth_provider.dart';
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
    await context.read<AuthProvider>().signIn(_email.text, _password.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Welcome back — local demo profile loaded.'),
      ),
    );
    goToProfile(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      currentRoute: AppRoutes.login,
      image: AppImages.lakeDock,
      imageQuote: '“Slow down. Breathe.\nFind yourself again.”',
      title: 'Welcome back',
      subtitle:
          'Log in to continue your quiet practice — your journal and '
          'favorites are waiting on this device.',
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
