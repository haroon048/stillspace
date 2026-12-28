import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/content_provider.dart';
import '../../services/app_mode.dart';
import '../../provider/favorites_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/story_card.dart';
import '../sounds/components/sound_card.dart';

/// 16. Favorites — tabs for stories, sounds and reflections.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final content = context.watch<ContentProvider>();
    final stories = content.stories
        .where((s) => favorites.storyIds.contains(s.id))
        .toList();
    final sounds = content.sounds
        .where((s) => favorites.soundIds.contains(s.id))
        .toList();
    final reflections = favorites.reflections.toList();

    return PageShell(
      currentRoute: AppRoutes.favorites,
      children: [
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeading(
                eyebrow: 'Favorites',
                title: 'Your saved quiet things',
                subtitle: AppConfig.isFirebase
                    ? 'Stories, sounds and reflections you loved — '
                          'saved to your account, ready whenever you are.'
                    : 'Stories, sounds and reflections you loved — kept '
                          'on this device (local demo mode), ready '
                          'whenever you are.',
              ),
              const SizedBox(height: 32),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _TabChip(
                    label: 'Stories (${stories.length})',
                    icon: Icons.menu_book_outlined,
                    selected: _tab == 0,
                    onTap: () => setState(() => _tab = 0),
                  ),
                  _TabChip(
                    label: 'Sounds (${sounds.length})',
                    icon: Icons.graphic_eq,
                    selected: _tab == 1,
                    onTap: () => setState(() => _tab = 1),
                  ),
                  _TabChip(
                    label: 'Reflections (${reflections.length})',
                    icon: Icons.bookmark_border,
                    selected: _tab == 2,
                    onTap: () => setState(() => _tab = 2),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              if (_tab == 0)
                stories.isEmpty
                    ? _EmptyState(
                        icon: Icons.menu_book_outlined,
                        title: 'No saved stories yet',
                        message:
                            'Tap the heart on any story in the library '
                            'and it will wait for you here.',
                        cta: 'Browse the library',
                        route: AppRoutes.reading,
                      )
                    : CardsGrid(
                        children: [
                          for (final story in stories) StoryCard(story: story),
                        ],
                      )
              else if (_tab == 1)
                sounds.isEmpty
                    ? _EmptyState(
                        icon: Icons.graphic_eq,
                        title: 'No favorite sounds yet',
                        message:
                            'Heart a sound in the mixer — rain and '
                            'fireplace make a lovely pair.',
                        cta: 'Open nature sounds',
                        route: AppRoutes.sounds,
                      )
                    : CardsGrid(
                        children: [
                          for (final sound in sounds) SoundCard(sound: sound),
                        ],
                      )
              else
                reflections.isEmpty
                    ? _EmptyState(
                        icon: Icons.bookmark_border,
                        title: 'No saved reflections yet',
                        message:
                            'Save a daily thought that speaks to you, '
                            'and revisit it here anytime.',
                        cta: 'Today’s reflection',
                        route: AppRoutes.reflection,
                      )
                    : Column(
                        children: [
                          for (final reflection in reflections) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(26),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.format_quote,
                                    color: AppColors.forest,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      reflection,
                                      style: AppTheme.heading(22),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Remove reflection',
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Color(0xFFB85450),
                                    ),
                                    onPressed: () =>
                                        favorites.toggleReflection(reflection),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                          ],
                        ],
                      ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TabChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: Icon(
        icon,
        size: 18,
        color: selected ? AppColors.white : AppColors.forest,
      ),
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      labelStyle: TextStyle(
        color: selected ? AppColors.white : AppColors.deepGreen,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      onSelected: (_) => onTap(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String cta;
  final String route;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    required this.cta,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(42),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 44, color: AppColors.forest),
          const SizedBox(height: 16),
          Text(title, style: AppTheme.heading(26), textAlign: TextAlign.center),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted, height: 1.6),
            ),
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: cta,
            icon: Icons.arrow_forward,
            onPressed: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(route, (r) => false),
          ),
        ],
      ),
    );
  }
}
