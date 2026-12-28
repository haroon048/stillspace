import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/section_heading.dart';
import 'components/immersive_scene.dart';

/// 8. Virtual Escape — immersive scenic cards, full-screen scenes.
class VirtualEscapeScreen extends StatelessWidget {
  const VirtualEscapeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      currentRoute: AppRoutes.escape,
      children: [
        PageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                eyebrow: 'Virtual escape',
                title: 'Go somewhere quiet, right now',
                subtitle:
                    'Choose a scene and step inside. Each escape opens '
                    'full-screen with a slow, gentle zoom and an optional '
                    'ambient sound that really plays.',
              ),
              const SizedBox(height: 38),
              CardsGrid(
                children: [
                  for (final scene in MockData.escapes)
                    Material(
                      borderRadius: BorderRadius.circular(26),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ImmersiveScene(scene: scene),
                            fullscreenDialog: true,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Image.asset(
                              scene.image,
                              height: 320,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      AppColors.deepGreen.withValues(
                                        alpha: 0.85,
                                      ),
                                    ],
                                    stops: const [0.4, 1],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.35),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.fullscreen,
                                      size: 15,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'Full-screen',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 22,
                              right: 22,
                              bottom: 22,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    scene.place.toUpperCase(),
                                    style: const TextStyle(
                                      color: AppColors.sand,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.8,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    scene.title,
                                    style: AppTheme.heading(
                                      27,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    scene.description,
                                    style: const TextStyle(
                                      color: AppColors.sage,
                                      fontSize: 14.5,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
