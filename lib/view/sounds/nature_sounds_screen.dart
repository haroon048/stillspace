import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../provider/content_provider.dart';
import '../../provider/sounds_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import 'components/sound_card.dart';

/// 6. Nature Sounds — real playable audio, layering mixer, favorites.
class NatureSoundsScreen extends StatelessWidget {
  const NatureSoundsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sounds = context.watch<SoundsProvider>();
    final content = context.watch<ContentProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);

    return PageShell(
      currentRoute: AppRoutes.sounds,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImages.forest,
              height: isMobile ? 320 : 400,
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
                        padding: const EdgeInsets.only(bottom: 40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'NATURE SOUNDS',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Build your own quiet place',
                              style: AppTheme.heading(
                                isMobile ? 34 : 48,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Rain, ocean, forest, wind, fireplace and '
                              'night — press play on one, or layer several '
                              'together with the mixer.',
                              style: TextStyle(
                                color: Color(0xFFE7EEE3),
                                fontSize: 16,
                                height: 1.55,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Master player bar
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.deepGreen,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Wrap(
                  spacing: 28,
                  runSpacing: 18,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          sounds.anyPlaying
                              ? 'Now playing: ${sounds.playingIds.length} '
                                    'sound${sounds.playingIds.length == 1 ? '' : 's'} layered'
                              : 'Nothing playing yet',
                          style: AppTheme.heading(22, color: AppColors.white),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Master volume controls every layer together.',
                          style: TextStyle(color: AppColors.sage, fontSize: 14),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 280,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.volume_down_outlined,
                            color: AppColors.sage,
                          ),
                          Expanded(
                            child: Slider(
                              value: sounds.masterVolume,
                              activeColor: AppColors.sand,
                              inactiveColor: AppColors.forest,
                              thumbColor: AppColors.sand,
                              onChanged: sounds.setMasterVolume,
                            ),
                          ),
                          const Icon(
                            Icons.volume_up_outlined,
                            color: AppColors.sage,
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: sounds.anyPlaying ? sounds.stopAll : null,
                      icon: const Icon(Icons.stop_circle_outlined),
                      label: const Text('Stop all'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        disabledForegroundColor: AppColors.nightMuted,
                        side: const BorderSide(color: AppColors.sage),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 44),
              const SectionHeading(
                eyebrow: 'Sound mixer',
                title: 'Layer sounds like a landscape',
                subtitle:
                    'Try rain + fireplace for a cabin evening, or ocean + '
                    'wind for the shore. Each slider controls one layer.',
              ),
              if (content.usingSampleContent && !content.loading) ...[
                const SizedBox(height: 14),
                const Text(
                  'Playing the bundled sample sound loops. Published '
                  'sounds from the library will appear here once '
                  'content is added.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                ),
              ],
              const SizedBox(height: 34),
              CardsGrid(
                children: [
                  for (final sound in content.sounds) SoundCard(sound: sound),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
