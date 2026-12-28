import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'responsive.dart';

/// Professional footer shown at the bottom of every screen.
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  void _go(BuildContext context, String route) {
    Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.sage,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.spa_outlined,
                color: AppColors.deepGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'StillSpace',
              style: AppTheme.heading(24, color: AppColors.white),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'A little space to breathe, read and reconnect.',
          style: TextStyle(color: AppColors.sage, fontSize: 15, height: 1.5),
        ),
        const SizedBox(height: 8),
        const Text(
          'Gentle reading, breathing, nature sounds, journaling and sleep — '
          'for busy people everywhere.',
          style: TextStyle(
            color: Color(0xFFB9C8B9),
            fontSize: 14,
            height: 1.55,
          ),
        ),
      ],
    );

    Widget linkColumn(String title, List<(String, String)> links) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: AppColors.sand,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 14),
          for (final (label, route) in links)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _go(context, route),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFFDCE6D8),
                    fontSize: 15,
                  ),
                ),
              ),
            ),
        ],
      );
    }

    final explore = linkColumn('Explore', const [
      ('Peaceful Reading', AppRoutes.reading),
      ('Relaxation Exercises', AppRoutes.relaxation),
      ('Nature Sounds', AppRoutes.sounds),
      ('Virtual Escape', AppRoutes.escape),
      ('Sleep Corner', AppRoutes.sleep),
    ]);
    final daily = linkColumn('Daily Practice', const [
      ('My Quiet Journal', AppRoutes.journal),
      ('Daily Reflection', AppRoutes.reflection),
      ('Digital Detox & Focus', AppRoutes.detox),
      ('Guided Breathing', AppRoutes.breathing),
      ('Favorites', AppRoutes.favorites),
    ]);
    final company = linkColumn('Company', const [
      ('About Us', AppRoutes.about),
      ('Contact Us', AppRoutes.contact),
      ('Privacy Policy', AppRoutes.privacy),
      ('Terms & Conditions', AppRoutes.terms),
      ('Log in', AppRoutes.login),
    ]);

    return Container(
      color: AppColors.deepGreen,
      padding: EdgeInsets.fromLTRB(
        Responsive.pagePadding(width),
        56,
        Responsive.pagePadding(width),
        32,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: brand),
                    const SizedBox(width: 40),
                    Expanded(flex: 2, child: explore),
                    Expanded(flex: 2, child: daily),
                    Expanded(flex: 2, child: company),
                  ],
                )
              else ...[
                brand,
                const SizedBox(height: 36),
                Wrap(
                  spacing: 48,
                  runSpacing: 32,
                  children: [explore, daily, company],
                ),
              ],
              const SizedBox(height: 44),
              const Divider(color: Color(0xFF3A5546)),
              const SizedBox(height: 20),
              Wrap(
                spacing: 24,
                runSpacing: 8,
                children: const [
                  Text(
                    '© 2026 StillSpace. Made for calmer days.',
                    style: TextStyle(color: Color(0xFFB9C8B9), fontSize: 13),
                  ),
                  Text(
                    'StillSpace is a self-care companion, not a substitute '
                    'for professional care.',
                    style: TextStyle(color: Color(0xFF8FA593), fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
