import 'package:flutter/material.dart';

import '../../../routes.dart';
import '../../../services/app_mode.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/page_shell.dart';
import '../../../widgets/responsive.dart';

/// Calm split layout for auth screens: scenic photo + form panel.
class AuthLayout extends StatelessWidget {
  final String currentRoute;
  final String image;
  final String imageQuote;
  final String title;
  final String subtitle;
  final Widget form;

  const AuthLayout({
    super.key,
    required this.currentRoute,
    required this.image,
    required this.imageQuote,
    required this.title,
    required this.subtitle,
    required this.form,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final formPanel = Padding(
      padding: EdgeInsets.all(isDesktop ? 48 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: AppTheme.heading(34)),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 15.5,
              height: 1.55,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 28),
          form,
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.sage.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 19,
                  color: AppColors.forest,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    AppConfig.isFirebase
                        ? 'Your account is secured by Firebase '
                              'Authentication. Your journal, mood '
                              'check-ins and favorites are private '
                              'to you.'
                        : 'Local demo mode: this creates a profile on '
                              'this device only. Firebase is not '
                              'connected yet, so no password is stored '
                              'or sent anywhere.',
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: AppColors.deepGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return PageShell(
      currentRoute: currentRoute,
      children: [
        PageContainer(
          maxWidth: 1080,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: isDesktop
                ? IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(image, fit: BoxFit.cover),
                              Positioned.fill(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        AppColors.deepGreen.withValues(
                                          alpha: 0.72,
                                        ),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 32,
                                right: 32,
                                bottom: 32,
                                child: Text(
                                  imageQuote,
                                  style: AppTheme.heading(
                                    26,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(flex: 6, child: formPanel),
                      ],
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(image, height: 200, fit: BoxFit.cover),
                      formPanel,
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

/// Email + password fields with validation and show/hide password.
class AuthFields extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool showPassword;
  final bool showName;
  final TextEditingController? nameController;
  final bool showConfirm;
  final TextEditingController? confirmController;

  const AuthFields({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    this.showPassword = true,
    this.showName = false,
    this.nameController,
    this.showConfirm = false,
    this.confirmController,
  });

  @override
  State<AuthFields> createState() => _AuthFieldsState();
}

class _AuthFieldsState extends State<AuthFields> {
  bool _obscure = true;
  bool _obscureConfirm = true;

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.showName) ...[
            TextFormField(
              controller: widget.nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Your name',
                hintText: 'e.g. Muhammad Haroon',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) => (value == null || value.trim().length < 2)
                  ? 'Please enter your name.'
                  : null,
            ),
            const SizedBox(height: 16),
          ],
          TextFormField(
            controller: widget.emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.mail_outline),
            ),
            validator: _validateEmail,
          ),
          if (widget.showPassword) ...[
            const SizedBox(height: 16),
            TextFormField(
              controller: widget.passwordController,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'At least 6 characters',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _obscure ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              validator: (value) => (value == null || value.length < 6)
                  ? 'Password must be at least 6 characters.'
                  : null,
            ),
          ],
          if (widget.showConfirm) ...[
            const SizedBox(height: 16),
            TextFormField(
              controller: widget.confirmController,
              obscureText: _obscureConfirm,
              decoration: InputDecoration(
                labelText: 'Confirm password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _obscureConfirm ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscureConfirm
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                ),
              ),
              validator: (value) => value != widget.passwordController.text
                  ? 'Passwords do not match.'
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}

/// "Already have an account? Log in" style footer link.
class AuthFooterLink extends StatelessWidget {
  final String text;
  final String linkLabel;
  final String route;

  const AuthFooterLink({
    super.key,
    required this.text,
    required this.linkLabel,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(text, style: const TextStyle(color: AppColors.textMuted)),
        TextButton(
          onPressed: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(route, (r) => false),
          style: TextButton.styleFrom(foregroundColor: AppColors.forest),
          child: Text(
            linkLabel,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

void goToProfile(BuildContext context) {
  Navigator.of(
    context,
  ).pushNamedAndRemoveUntil(AppRoutes.profile, (r) => false);
}
