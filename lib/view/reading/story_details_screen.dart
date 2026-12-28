import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/content_provider.dart';
import '../../services/analytics_service.dart';
import '../../provider/favorites_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_image.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/story_card.dart';

/// 3. Story Details — full text, font-size controls, related stories.
class StoryDetailsScreen extends StatefulWidget {
  final String storyId;

  const StoryDetailsScreen({super.key, required this.storyId});

  @override
  State<StoryDetailsScreen> createState() => _StoryDetailsScreenState();
}

class _StoryDetailsScreenState extends State<StoryDetailsScreen> {
  double _fontSize = 18;
  bool _loggedOpen = false;

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();
    final story = content.storyById(widget.storyId) ?? content.stories.first;
    final related = content.stories.where((s) => s.id != story.id).toList()
      ..sort((a, b) {
        final aScore = a.category == story.category ? 0 : 1;
        final bScore = b.category == story.category ? 0 : 1;
        return aScore.compareTo(bScore);
      });
    if (!_loggedOpen) {
      _loggedOpen = true;
      context.read<AnalyticsService>().logStoryOpen(story.id, story.category);
    }
    final favorites = context.watch<FavoritesProvider>();
    final isFavorite = favorites.isStoryFavorite(story.id);
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);

    return PageShell(
      currentRoute: AppRoutes.reading,
      children: [
        PageContainer(
          maxWidth: 900,
          topPadding: 36,
          bottomPadding: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton.icon(
                onPressed: () => Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(AppRoutes.reading, (r) => false),
                icon: const Icon(Icons.arrow_back, size: 18),
                label: const Text('Back to library'),
                style: TextButton.styleFrom(foregroundColor: AppColors.forest),
              ),
              const SizedBox(height: 18),
              Text(
                story.category.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.2,
                  color: AppColors.forest,
                ),
              ),
              const SizedBox(height: 12),
              Text(story.title, style: AppTheme.heading(isMobile ? 36 : 48)),
              const SizedBox(height: 14),
              Text(
                story.excerpt,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.schedule_outlined,
                        size: 17,
                        color: AppColors.forest,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${story.minutes} min read · ${story.author}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.forest,
                        ),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    onPressed: () => favorites.toggleStory(
                      story.id,
                      title: story.title,
                      image: story.image,
                    ),
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: isFavorite
                          ? const Color(0xFFB85450)
                          : AppColors.forest,
                    ),
                    label: Text(
                      isFavorite ? 'Saved to favorites' : 'Save to favorites',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.deepGreen,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  // Reading controls: font size
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Smaller text',
                          icon: const Icon(Icons.text_decrease, size: 19),
                          onPressed: _fontSize > 15
                              ? () => setState(() => _fontSize -= 1)
                              : null,
                        ),
                        Text(
                          '${_fontSize.round()}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        IconButton(
                          tooltip: 'Larger text',
                          icon: const Icon(Icons.text_increase, size: 19),
                          onPressed: _fontSize < 24
                              ? () => setState(() => _fontSize += 1)
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        PageContainer(
          maxWidth: 900,
          topPadding: 0,
          bottomPadding: 16,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AppImage(
              story.image,
              height: isMobile ? 260 : 420,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        PageContainer(
          maxWidth: 760,
          topPadding: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final paragraph in story.body) ...[
                Text(
                  paragraph,
                  style: TextStyle(
                    fontSize: _fontSize,
                    height: 1.85,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 26),
              ],
              const Divider(color: AppColors.border),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Icon(Icons.spa_outlined, color: AppColors.forest),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Take one slow breath before you scroll on. '
                      'The calm is yours to keep.',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: AppColors.textMuted,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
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
                  eyebrow: 'Keep reading',
                  title: 'Related stories',
                ),
                const SizedBox(height: 32),
                CardsGrid(
                  children: [
                    for (final item in related.take(3)) StoryCard(story: item),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
