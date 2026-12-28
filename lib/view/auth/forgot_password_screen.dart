import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/auth_provider.dart';
import '../../services/app_mode.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_buttons.dart';
import 'components/auth_layout.dart';

/// 14. Forgot Password (demo — real reset email comes with Firebase).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _unusedPassword = TextEditingController();
  bool _busy = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    _unusedPassword.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().sendPasswordReset(_email.text);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _sent = true;
      });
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
      currentRoute: AppRoutes.forgotPassword,
      image: AppImages.rainWindow,
      imageQuote: '“Rain on the window,\nnowhere to rush.”',
      title: 'Forgot your password?',
      subtitle:
          'Enter your email and we will help you get back into your '
          'quiet space.',
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthFields(
            formKey: _formKey,
            emailController: _email,
            passwordController: _unusedPassword,
            showPassword: false,
          ),
          const SizedBox(height: 20),
          if (_sent)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.sage.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.mark_email_read_outlined,
                    color: AppColors.forest,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppConfig.isFirebase
                          ? 'If an account exists for this email, a '
                                'password-reset link is on its way. '
                                'Please check your inbox (and spam '
                                'folder).'
                          : 'Local demo mode: no email has actually '
                                'been sent, because Firebase is not '
                                'connected yet. For now, you can '
                                'simply log in again — the local demo '
                                'profile does not store a password.',
                      style: const TextStyle(
                        color: AppColors.deepGreen,
                        height: 1.55,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            PrimaryButton(
              label: _busy ? 'Sending…' : 'Send reset link',
              icon: Icons.mail_outline,
              onPressed: _busy ? null : _submit,
            ),
          const SizedBox(height: 18),
          const AuthFooterLink(
            text: 'Remembered it?',
            linkLabel: 'Back to log in',
            route: AppRoutes.login,
          ),
        ],
      ),
    );
  }
}
