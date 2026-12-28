import 'package:flutter/material.dart';

import '../../data/app_images.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';

/// 17. About Us — brand story, mission, values, imagery.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);
    final isMobile = Responsive.isMobile(width);

    return PageShell(
      currentRoute: AppRoutes.about,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImages.heroMountainLake,
              height: isMobile ? 340 : 460,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      AppColors.deepGreen.withValues(alpha: 0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.pagePadding(width),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 42),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ABOUT STILLSPACE',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'The internet needed\na quieter room',
                              style: AppTheme.heading(
                                isMobile ? 36 : 52,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        PageContainer(
          maxWidth: 980,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'StillSpace began with a simple observation: most of '
                'the internet is designed to take your attention, '
                'faster and louder every year. We wanted to build the '
                'opposite — a place designed to give attention back.',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 21,
                  height: 1.7,
                  color: AppColors.deepGreen,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'So we made a little space to breathe, read and '
                'reconnect: short peaceful stories instead of endless '
                'feeds, breathing patterns instead of notifications, '
                'rain and ocean instead of autoplay, a private journal '
                'instead of a public timeline. Everything here is '
                'intentionally gentle, intentionally finite, and '
                'intentionally yours.',
                style: TextStyle(fontSize: 16.5, height: 1.75),
              ),
              const SizedBox(height: 20),
              const Text(
                'StillSpace is for busy people everywhere — students, '
                'parents, professionals, night-shift workers, anyone '
                'whose mind rarely gets to be quiet. You do not need '
                'an hour. Two honest minutes count.',
                style: TextStyle(fontSize: 16.5, height: 1.75),
              ),
            ],
          ),
        ),
        Container(
          color: AppColors.sage.withValues(alpha: 0.35),
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  eyebrow: 'Our values',
                  title: 'How we build calm',
                ),
                const SizedBox(height: 34),
                CardsGrid(
                  children: const [
                    _ValueCard(
                      icon: Icons.spa_outlined,
                      title: 'Gentleness first',
                      text:
                          'No streaks to break, no guilt, no red badges. '
                          'Rest is never something you have to earn here.',
                    ),
                    _ValueCard(
                      icon: Icons.lock_outline,
                      title: 'Private by default',
                      text:
                          'Your journal and favorites live on your device '
                          'in this phase. Cloud sync, when it arrives, '
                          'will be opt-in and explained in plain language.',
                    ),
                    _ValueCard(
                      icon: Icons.handshake_outlined,
                      title: 'Honest always',
                      text:
                          'We label demo features as demo, real audio as '
                          'real, and we never pretend to be medical care. '
                          'Trust is a feature.',
                    ),
                    _ValueCard(
                      icon: Icons.public_outlined,
                      title: 'For everyone, everywhere',
                      text:
                          'Calm should not be a luxury product. StillSpace '
                          'is designed to be welcoming across countries, '
                          'cultures, ages and abilities.',
                    ),
                    _ValueCard(
                      icon: Icons.eco_outlined,
                      title: 'Nature as teacher',
                      text:
                          'Forests, lakes and tides set our pace. Slow, '
                          'seasonal, and quietly restorative beats fast '
                          'and frantic, every time.',
                    ),
                    _ValueCard(
                      icon: Icons.favorite_border,
                      title: 'Small is enough',
                      text:
                          'Three minutes of breathing. One page of '
                          'journaling. A single kind sentence. Small '
                          'practices, repeated, change lives.',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Image.asset(
                          AppImages.forestPath,
                          height: 420,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                    Expanded(child: _missionText(context)),
                  ],
                )
              else ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.asset(
                    AppImages.forestPath,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 32),
                _missionText(context),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _missionText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SectionHeading(
          eyebrow: 'Our mission',
          title: 'A calmer relationship with your own mind',
        ),
        const SizedBox(height: 20),
        const Text(
          'We believe peace is a practice, not a personality trait. '
          'StillSpace exists to make that practice easy to start and '
          'easy to return to — on good days, hard days, and all the '
          'ordinary days in between.',
          style: TextStyle(fontSize: 16.5, height: 1.75),
        ),
        const SizedBox(height: 16),
        const Text(
          'Next, we are building optional Firebase accounts so your '
          'journal and favorites can travel with you across devices — '
          'always opt-in, always private. Until then, everything '
          'works right here, on this device.',
          style: TextStyle(fontSize: 16.5, height: 1.75),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            PrimaryButton(
              label: 'Start your journey',
              icon: Icons.arrow_forward,
              onPressed: () => Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.reading, (r) => false),
            ),
            SecondaryButton(
              label: 'Contact us',
              onPressed: () => Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.contact, (r) => false),
            ),
          ],
        ),
      ],
    );
  }
}

class _ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: AppColors.sage,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.deepGreen, size: 26),
          ),
          const SizedBox(height: 18),
          Text(title, style: AppTheme.heading(22)),
          const SizedBox(height: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.6,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
