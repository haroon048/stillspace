import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/auth_provider.dart';
import '../../routes.dart';
import '../../widgets/app_buttons.dart';
import 'components/auth_layout.dart';

/// 13. Signup (local demo — Firebase Auth in the next phase).
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _agreed = false;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Terms & Privacy Policy.'),
        ),
      );
      return;
    }
    setState(() => _busy = true);
    await context.read<AuthProvider>().signUp(
      _name.text,
      _email.text,
      _password.text,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created on this device. Welcome to StillSpace.'),
      ),
    );
    goToProfile(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      currentRoute: AppRoutes.signup,
      image: AppImages.sunriseHills,
      imageQuote: '“A little space to breathe,\nread and reconnect.”',
      title: 'Begin your quiet practice',
      subtitle:
          'Create a free account to keep your journal, favorites and '
          'preferences together.',
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthFields(
            formKey: _formKey,
            emailController: _email,
            passwordController: _password,
            showName: true,
            nameController: _name,
            showConfirm: true,
            confirmController: _confirm,
          ),
          const SizedBox(height: 14),
          CheckboxListTile(
            value: _agreed,
            onChanged: (value) => setState(() => _agreed = value ?? false),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'I agree to the Terms & Conditions and Privacy Policy.',
              style: TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(height: 10),
          PrimaryButton(
            label: _busy ? 'Creating account…' : 'Create account',
            icon: Icons.person_add_alt_outlined,
            onPressed: _busy ? null : _submit,
          ),
          const SizedBox(height: 18),
          const AuthFooterLink(
            text: 'Already have an account?',
            linkLabel: 'Log in',
            route: AppRoutes.login,
          ),
        ],
      ),
    );
  }
}
