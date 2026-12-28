import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/app_buttons.dart';
import '../../../widgets/responsive.dart';

/// Newsletter signup (frontend demo — honest copy, nothing is sent yet).
class NewsletterBox extends StatefulWidget {
  const NewsletterBox({super.key});

  @override
  State<NewsletterBox> createState() => _NewsletterBoxState();
}

class _NewsletterBoxState extends State<NewsletterBox> {
  final TextEditingController _controller = TextEditingController();
  String? _error;
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _controller.text.trim();
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    setState(() {
      _error = valid ? null : 'Please enter a valid email address.';
      _done = valid;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    return Container(
      padding: EdgeInsets.all(isMobile ? 28 : 44),
      decoration: BoxDecoration(
        color: AppColors.deepGreen,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'One calm email, every Sunday',
            style: AppTheme.heading(32, color: AppColors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'A short story, a breathing practice and one gentle idea for '
            'the week ahead. No noise, no spam — unsubscribe anytime.',
            style: TextStyle(
              color: AppColors.sage,
              fontSize: 15.5,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 24),
          if (_done)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.forest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_outline, color: AppColors.white),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Thank you — you are on the list for this demo. '
                      'Real sending starts with the Firebase phase, so no '
                      'email has been sent yet.',
                      style: TextStyle(color: AppColors.white, height: 1.45),
                    ),
                  ),
                ],
              ),
            )
          else if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _emailField(),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Join the newsletter',
                  light: true,
                  onPressed: _submit,
                ),
              ],
            )
          else
            Row(
              children: [
                Expanded(child: _emailField()),
                const SizedBox(width: 14),
                PrimaryButton(
                  label: 'Join the newsletter',
                  light: true,
                  onPressed: _submit,
                ),
              ],
            ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: AppColors.sand)),
          ],
        ],
      ),
    );
  }

  Widget _emailField() {
    return TextField(
      controller: _controller,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        hintText: 'Your email address',
        prefixIcon: Icon(Icons.mail_outline),
      ),
      onSubmitted: (_) => _submit(),
    );
  }
}
