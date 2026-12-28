import 'package:flutter/material.dart';

import '../../data/legal_data.dart';
import '../../model/legal_section.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';

/// Shared legal page layout (Privacy / Terms) with a contents index
/// that scrolls to each section.
class LegalScreen extends StatefulWidget {
  final String currentRoute;
  final String eyebrow;
  final String title;
  final String intro;
  final List<LegalSection> sections;

  const LegalScreen({
    super.key,
    required this.currentRoute,
    required this.eyebrow,
    required this.title,
    required this.intro,
    required this.sections,
  });

  @override
  State<LegalScreen> createState() => _LegalScreenState();
}

class _LegalScreenState extends State<LegalScreen> {
  final List<GlobalKey> _sectionKeys = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.sections.length; i++) {
      _sectionKeys.add(GlobalKey());
    }
  }

  void _scrollTo(int index) {
    final context = _sectionKeys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final contents = Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Contents', style: AppTheme.heading(20)),
          const SizedBox(height: 14),
          for (int i = 0; i < widget.sections.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _scrollTo(i),
                child: Text(
                  widget.sections[i].title,
                  style: const TextStyle(
                    color: AppColors.forest,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < widget.sections.length; i++) ...[
          Container(
            key: _sectionKeys[i],
            padding: const EdgeInsets.only(top: 8),
            child: Text(widget.sections[i].title, style: AppTheme.heading(26)),
          ),
          const SizedBox(height: 14),
          for (final paragraph in widget.sections[i].paragraphs) ...[
            Text(paragraph, style: const TextStyle(fontSize: 16, height: 1.75)),
            const SizedBox(height: 14),
          ],
          for (final bullet in widget.sections[i].bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(Icons.circle, size: 7, color: AppColors.forest),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      bullet,
                      style: const TextStyle(fontSize: 16, height: 1.65),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 26),
        ],
      ],
    );

    return PageShell(
      currentRoute: widget.currentRoute,
      children: [
        PageContainer(
          maxWidth: 1080,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.eyebrow.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.2,
                  color: AppColors.forest,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                style: AppTheme.heading(Responsive.isMobile(width) ? 34 : 46),
              ),
              const SizedBox(height: 12),
              const Text(
                'Last updated: ${LegalData.updated}',
                style: TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Text(
                  widget.intro,
                  style: const TextStyle(fontSize: 17, height: 1.7),
                ),
              ),
              const SizedBox(height: 44),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 300, child: contents),
                    const SizedBox(width: 44),
                    Expanded(child: body),
                  ],
                )
              else ...[
                contents,
                const SizedBox(height: 36),
                body,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// 19. Privacy Policy.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalScreen(
      currentRoute: AppRoutes.privacy,
      eyebrow: 'Privacy Policy',
      title: 'Your quiet thoughts stay yours',
      intro: LegalData.privacyIntro,
      sections: LegalData.privacySections,
    );
  }
}

/// 20. Terms & Conditions.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalScreen(
      currentRoute: AppRoutes.terms,
      eyebrow: 'Terms & Conditions',
      title: 'The gentle rules of this space',
      intro: LegalData.termsIntro,
      sections: LegalData.termsSections,
    );
  }
}
