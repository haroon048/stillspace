import 'package:flutter/material.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';

/// 18. Contact Us — form with validation + success state, FAQ accordion.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  String _topic = 'General question';
  bool _sent = false;

  static const List<String> _topics = [
    'General question',
    'Feedback & ideas',
    'Technical help',
    'Privacy question',
    'Partnership',
  ];

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sent = true);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final form = Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
      ),
      child: _sent
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.mark_email_read_outlined,
                  size: 46,
                  color: AppColors.forest,
                ),
                const SizedBox(height: 18),
                Text('Thank you for writing', style: AppTheme.heading(28)),
                const SizedBox(height: 12),
                const Text(
                  'Demo phase: your message has been validated in the '
                  'browser but not sent to a server yet — real message '
                  'delivery arrives with the Firebase phase. '
                  'For anything urgent, email hello@stillspace.example.',
                  style: TextStyle(height: 1.65, color: AppColors.textMuted),
                ),
                const SizedBox(height: 22),
                SecondaryButton(
                  label: 'Write another message',
                  onPressed: () => setState(() {
                    _sent = false;
                    _message.clear();
                  }),
                ),
              ],
            )
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Send us a message', style: AppTheme.heading(26)),
                  const SizedBox(height: 22),
                  TextFormField(
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Your name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().length < 2)
                        ? 'Please enter your name.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      hintText: 'you@example.com',
                      prefixIcon: Icon(Icons.mail_outline),
                    ),
                    validator: (value) {
                      final email = value?.trim() ?? '';
                      if (email.isEmpty) return 'Email is required.';
                      if (!RegExp(
                        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                      ).hasMatch(email)) {
                        return 'Please enter a valid email address.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _topic,
                    decoration: const InputDecoration(
                      labelText: 'Topic',
                      prefixIcon: Icon(Icons.topic_outlined),
                    ),
                    items: [
                      for (final topic in _topics)
                        DropdownMenuItem(value: topic, child: Text(topic)),
                    ],
                    onChanged: (value) =>
                        setState(() => _topic = value ?? _topic),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _message,
                    minLines: 5,
                    maxLines: 9,
                    decoration: const InputDecoration(
                      labelText: 'Message',
                      hintText: 'How can we help?',
                    ),
                    validator: (value) =>
                        (value == null || value.trim().length < 10)
                        ? 'Please write at least a sentence or two.'
                        : null,
                  ),
                  const SizedBox(height: 22),
                  PrimaryButton(
                    label: 'Send message',
                    icon: Icons.send_outlined,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
    );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(
            AppImages.books,
            height: 280,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 26),
        const _ContactRow(
          icon: Icons.mail_outline,
          title: 'Email',
          text: 'hello@stillspace.example',
        ),
        const _ContactRow(
          icon: Icons.schedule_outlined,
          title: 'Response time',
          text: 'We read every message and reply within 2–3 working days.',
        ),
        const _ContactRow(
          icon: Icons.public_outlined,
          title: 'Where we are',
          text:
              'StillSpace is an online platform for busy people '
              'everywhere — no office visits, just calm, delivered '
              'to your browser.',
        ),
        const _ContactRow(
          icon: Icons.favorite_border,
          title: 'In a crisis?',
          text:
              'StillSpace is not emergency care. If you are struggling, '
              'please contact a trusted person or a support line in '
              'your country right away.',
        ),
      ],
    );

    return PageShell(
      currentRoute: AppRoutes.contact,
      children: [
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                eyebrow: 'Contact us',
                title: 'We would love to hear from you',
                subtitle:
                    'Questions, feedback, kind words, bug reports — '
                    'all welcome. A human reads every message.',
              ),
              const SizedBox(height: 38),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: form),
                    const SizedBox(width: 36),
                    Expanded(flex: 5, child: side),
                  ],
                )
              else ...[
                form,
                const SizedBox(height: 32),
                side,
              ],
              const SizedBox(height: 64),
              const SectionHeading(
                eyebrow: 'Frequently asked questions',
                title: 'Quick answers',
              ),
              const SizedBox(height: 30),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: Column(
                  children: [
                    for (final faq in MockData.faqs)
                      Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: ExpansionTile(
                          title: Text(
                            faq.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.deepGreen,
                            ),
                          ),
                          iconColor: AppColors.forest,
                          collapsedIconColor: AppColors.forest,
                          shape: const Border(),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            20,
                            0,
                            20,
                            20,
                          ),
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                faq.text,
                                style: const TextStyle(
                                  height: 1.65,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _ContactRow({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              color: AppColors.sage,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.deepGreen, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepGreen,
                    fontSize: 15.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
