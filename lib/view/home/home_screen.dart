import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../provider/content_provider.dart';
import '../../provider/sounds_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/story_card.dart';
import 'components/experience_card.dart';
import 'components/mood_checkin.dart';
import 'components/newsletter_box.dart';

/// 1. Home screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _go(BuildContext context, String route) {
    Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    final todayIndex = DateTime.now()
        .difference(DateTime(DateTime.now().year))
        .inDays;
    final content = context.watch<ContentProvider>();
    final thought = content.reflectionForDay(todayIndex).thought;

    return PageShell(
      currentRoute: AppRoutes.home,
      children: [
        // ---------------------------------------------------------- hero
        Stack(
          children: [
            Image.asset(
              AppImages.heroMountainLake,
              height: isMobile ? 560 : 640,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.deepGreen.withValues(alpha: 0.72),
                      AppColors.deepGreen.withValues(alpha: 0.25),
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
                      alignment: Alignment.centerLeft,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 640),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: AppColors.white.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                              child: const Text(
                                'A LITTLE SPACE TO BREATHE, READ AND RECONNECT',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.6,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Text(
                              'Slow down. Breathe.\nFind yourself again.',
                              style: AppTheme.heading(
                                isMobile ? 42 : 60,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 18),
                            const Text(
                              'Peaceful stories, guided breathing, nature '
                              'sounds, journaling and sleep experiences — '
                              'a calm corner of the internet, made for busy '
                              'people everywhere.',
                              style: TextStyle(
                                color: Color(0xFFE7EEE3),
                                fontSize: 17,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 30),
                            Wrap(
                              spacing: 14,
                              runSpacing: 12,
                              children: [
                                PrimaryButton(
                                  label: 'Start Your Journey',
                                  icon: Icons.arrow_forward,
                                  onPressed: () =>
                                      _go(context, AppRoutes.reading),
                                ),
                                OutlinedButton(
                                  onPressed: () =>
                                      _go(context, AppRoutes.relaxation),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.white,
                                    side: const BorderSide(
                                      color: AppColors.white,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 26,
                                      vertical: 16,
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                  child: const Text('Explore Features'),
                                ),
                              ],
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

        // --------------------------------------------------- mood check-in
        PageContainer(
          topPadding: 56,
          bottomPadding: 8,
          child: const MoodCheckin(),
        ),

        // --------------------------------------------- featured experiences
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                eyebrow: 'Featured experiences',
                title: 'Begin wherever you are',
                subtitle:
                    'Six gentle doorways into calm. Pick the one your '
                    'day is asking for.',
              ),
              const SizedBox(height: 36),
              CardsGrid(
                children: [
                  ExperienceCard(
                    title: 'Peaceful Reading',
                    subtitle: 'Short, soothing stories for slow moments.',
                    image: AppImages.bookCoffee,
                    icon: Icons.menu_book_outlined,
                    onTap: () => _go(context, AppRoutes.reading),
                  ),
                  ExperienceCard(
                    title: 'Guided Breathing',
                    subtitle: 'Animated breathing patterns that steady you.',
                    image: AppImages.yogaSunset,
                    icon: Icons.air,
                    onTap: () => _go(context, AppRoutes.breathing),
                  ),
                  ExperienceCard(
                    title: 'Nature Sounds',
                    subtitle: 'Rain, ocean, forest — layer your own mix.',
                    image: AppImages.rainWindow,
                    icon: Icons.graphic_eq,
                    onTap: () => _go(context, AppRoutes.sounds),
                  ),
                  ExperienceCard(
                    title: 'Quiet Journal',
                    subtitle: 'Gratitude, letting go, letters to yourself.',
                    image: AppImages.writing,
                    icon: Icons.edit_note_outlined,
                    onTap: () => _go(context, AppRoutes.journal),
                  ),
                  ExperienceCard(
                    title: 'Virtual Escape',
                    subtitle: 'Full-screen scenes from the calmest places.',
                    image: AppImages.beach,
                    icon: Icons.landscape_outlined,
                    onTap: () => _go(context, AppRoutes.escape),
                  ),
                  ExperienceCard(
                    title: 'Sleep Corner',
                    subtitle: 'Bedtime stories, night sounds, dim light.',
                    image: AppImages.milkyWay,
                    icon: Icons.bedtime_outlined,
                    onTap: () => _go(context, AppRoutes.sleep),
                  ),
                ],
              ),
            ],
          ),
        ),

        // ------------------------------------------------- reading preview
        Container(
          color: AppColors.sage.withValues(alpha: 0.35),
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: SectionHeading(
                        eyebrow: 'Peaceful reading',
                        title: 'Stories that slow the heart rate',
                      ),
                    ),
                    if (!isMobile)
                      SecondaryButton(
                        label: 'Open the library',
                        icon: Icons.arrow_forward,
                        onPressed: () => _go(context, AppRoutes.reading),
                      ),
                  ],
                ),
                const SizedBox(height: 36),
                CardsGrid(
                  children: [
                    for (final story in content.stories.take(3))
                      StoryCard(story: story),
                  ],
                ),
                if (isMobile) ...[
                  const SizedBox(height: 24),
                  SecondaryButton(
                    label: 'Open the library',
                    icon: Icons.arrow_forward,
                    onPressed: () => _go(context, AppRoutes.reading),
                  ),
                ],
              ],
            ),
          ),
        ),

        // --------------------------------------- relaxation + sounds preview
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                eyebrow: 'Relaxation & sounds',
                title: 'Two minutes is enough to reset',
                subtitle:
                    'Try a breathing pattern, or press play and let the '
                    'rain do the work. Sounds really play — and layer.',
              ),
              const SizedBox(height: 36),
              CardsGrid(
                children: [
                  for (final exercise in MockData.exercises.take(3))
                    _ExercisePreviewCard(
                      title: exercise.title,
                      kind: exercise.kind,
                      minutes: exercise.minutes,
                      image: exercise.image,
                      onTap: () =>
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            AppRoutes.breathing,
                            (r) => false,
                            arguments: exercise.patternId,
                          ),
                    ),
                ],
              ),
              const SizedBox(height: 28),
              _SoundsPreviewRow(
                onOpenSounds: () => _go(context, AppRoutes.sounds),
              ),
            ],
          ),
        ),

        // ------------------------------------------------ daily reflection
        Container(
          color: AppColors.white,
          child: PageContainer(
            child: Column(
              children: [
                const SectionHeading(
                  eyebrow: 'Daily reflection',
                  title: 'A thought to carry today',
                  center: true,
                ),
                const SizedBox(height: 28),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Text(
                    '“$thought”',
                    textAlign: TextAlign.center,
                    style: AppTheme.heading(30),
                  ),
                ),
                const SizedBox(height: 28),
                PrimaryButton(
                  label: 'Reflect on this',
                  icon: Icons.arrow_forward,
                  onPressed: () => _go(context, AppRoutes.reflection),
                ),
              ],
            ),
          ),
        ),

        // --------------------------------------------------------- quote
        Stack(
          children: [
            Image.asset(
              AppImages.sunsetField,
              height: 380,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.deepGreen.withValues(alpha: 0.45),
                ),
              ),
            ),
            Positioned.fill(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 820),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.format_quote,
                          color: AppColors.sand,
                          size: 36,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Almost everything will work again if you unplug '
                          'it for a few minutes. Including you.',
                          textAlign: TextAlign.center,
                          style: AppTheme.heading(
                            isMobile ? 26 : 34,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          '— Anne Lamott',
                          style: TextStyle(
                            color: AppColors.sage,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        // ----------------------------------------------------- newsletter
        const PageContainer(child: NewsletterBox()),
      ],
    );
  }
}

class _ExercisePreviewCard extends StatelessWidget {
  final String title;
  final String kind;
  final int minutes;
  final String image;
  final VoidCallback onTap;

  const _ExercisePreviewCard({
    required this.title,
    required this.kind,
    required this.minutes,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                image,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kind.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                        color: AppColors.forest,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(title, style: AppTheme.heading(22)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_outlined,
                          size: 16,
                          color: AppColors.forest,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$minutes min',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.forest,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.play_circle_outline,
                          color: AppColors.forest,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SoundsPreviewRow extends StatelessWidget {
  final VoidCallback onOpenSounds;

  const _SoundsPreviewRow({required this.onOpenSounds});

  @override
  Widget build(BuildContext context) {
    final sounds = context.watch<SoundsProvider>();
    final content = context.watch<ContentProvider>();
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.deepGreen,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Nature sounds, right now',
                  style: AppTheme.heading(24, color: AppColors.white),
                ),
              ),
              TextButton.icon(
                onPressed: onOpenSounds,
                icon: const Icon(Icons.arrow_forward, size: 16),
                label: const Text('Open mixer'),
                style: TextButton.styleFrom(foregroundColor: AppColors.sand),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Tap to play. Tap another to layer them together.',
            style: TextStyle(color: AppColors.sage, fontSize: 14),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final sound in content.sounds)
                FilterChip(
                  avatar: Icon(
                    sounds.isPlaying(sound.id) ? Icons.pause : Icons.play_arrow,
                    size: 18,
                    color: sounds.isPlaying(sound.id)
                        ? AppColors.deepGreen
                        : AppColors.white,
                  ),
                  label: Text(sound.name),
                  selected: sounds.isPlaying(sound.id),
                  showCheckmark: false,
                  backgroundColor: AppColors.forest,
                  selectedColor: AppColors.sand,
                  labelStyle: TextStyle(
                    color: sounds.isPlaying(sound.id)
                        ? AppColors.deepGreen
                        : AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  onSelected: (_) async {
                    try {
                      await sounds.toggle(sound.id);
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(e.toString())));
                      }
                    }
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}
