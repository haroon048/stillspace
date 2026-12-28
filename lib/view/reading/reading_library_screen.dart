import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../provider/content_provider.dart';
import '../../provider/favorites_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/app_image.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/story_card.dart';

/// 2. Peaceful Reading Library — search, categories, featured story.
class ReadingLibraryScreen extends StatefulWidget {
  const ReadingLibraryScreen({super.key});

  @override
  State<ReadingLibraryScreen> createState() => _ReadingLibraryScreenState();
}

class _ReadingLibraryScreenState extends State<ReadingLibraryScreen> {
  String _query = '';
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    final content = context.watch<ContentProvider>();
    final allStories = content.stories;
    final featured = allStories.firstWhere(
      (s) => s.featured,
      orElse: () => allStories.first,
    );
    final favorites = context.watch<FavoritesProvider>();

    final filtered = allStories.where((story) {
      final inCategory = _category == 'All' || story.category == _category;
      final q = _query.trim().toLowerCase();
      final inSearch =
          q.isEmpty ||
          story.title.toLowerCase().contains(q) ||
          story.excerpt.toLowerCase().contains(q) ||
          story.category.toLowerCase().contains(q);
      return inCategory && inSearch;
    }).toList();

    return PageShell(
      currentRoute: AppRoutes.reading,
      children: [
        // Editorial hero
        Stack(
          children: [
            Image.asset(
              AppImages.library,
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
                      AppColors.deepGreen.withValues(alpha: 0.78),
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
                              'PEACEFUL READING LIBRARY',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Stories for a slower heartbeat',
                              style: AppTheme.heading(
                                isMobile ? 34 : 48,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Short, gentle reads — three to five minutes '
                              'each. Save the ones you love.',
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
              // Featured story
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppImage(
                            featured.image,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          _featuredText(context, featured, favorites),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: AppImage(
                              featured.image,
                              height: 340,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Expanded(
                            flex: 6,
                            child: _featuredText(context, featured, favorites),
                          ),
                        ],
                      ),
              ),
              if (content.loading) ...[
                const SizedBox(height: 24),
                const LinearProgressIndicator(color: AppColors.forest),
              ] else if (content.usingSampleContent) ...[
                const SizedBox(height: 24),
                const Text(
                  'Showing sample stories bundled with the app. '
                  'Published stories from the library will appear '
                  'here once content is added.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                ),
              ],
              const SizedBox(height: 48),

              // Search + categories
              const SectionHeading(
                eyebrow: 'Browse the library',
                title: 'Find your story',
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: const InputDecoration(
                    hintText: 'Search stories…',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final category in MockData.storyCategories)
                    ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      showCheckmark: false,
                      labelStyle: TextStyle(
                        color: _category == category
                            ? AppColors.white
                            : AppColors.deepGreen,
                        fontWeight: FontWeight.w600,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      onSelected: (_) => setState(() => _category = category),
                    ),
                ],
              ),
              const SizedBox(height: 32),

              if (filtered.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(36),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.menu_book_outlined,
                        size: 40,
                        color: AppColors.forest,
                      ),
                      const SizedBox(height: 14),
                      Text('No stories found', style: AppTheme.heading(24)),
                      const SizedBox(height: 8),
                      const Text(
                        'Try a different search word or category.',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                      const SizedBox(height: 18),
                      SecondaryButton(
                        label: 'Show all stories',
                        onPressed: () => setState(() {
                          _query = '';
                          _category = 'All';
                        }),
                      ),
                    ],
                  ),
                )
              else
                CardsGrid(
                  children: [
                    for (final story in filtered) StoryCard(story: story),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _featuredText(
    BuildContext context,
    dynamic featured,
    FavoritesProvider favorites,
  ) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.sand.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'FEATURED STORY',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                    color: AppColors.deepGreen,
                  ),
                ),
              ),
              const Spacer(),
              FavoriteButton(
                isFavorite: favorites.isStoryFavorite(featured.id),
                onPressed: () => favorites.toggleStory(
                  featured.id,
                  title: featured.title,
                  image: featured.image,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(featured.title, style: AppTheme.heading(34)),
          const SizedBox(height: 12),
          Text(
            featured.excerpt,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(
                Icons.schedule_outlined,
                size: 17,
                color: AppColors.forest,
              ),
              const SizedBox(width: 6),
              Text(
                '${featured.minutes} min read · ${featured.category}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.forest,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: 'Read the featured story',
            icon: Icons.arrow_forward,
            onPressed: () => Navigator.of(
              context,
            ).pushNamed(AppRoutes.story, arguments: featured.slug),
          ),
        ],
      ),
    );
  }
}
