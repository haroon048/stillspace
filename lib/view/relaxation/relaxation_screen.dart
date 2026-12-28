import 'package:flutter/material.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../model/exercise.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';

/// 4. Relaxation Exercises — breathing, box breathing, mindfulness,
/// five-minute reset and more.
class RelaxationScreen extends StatelessWidget {
  const RelaxationScreen({super.key});

  void _openBreathing(BuildContext context, Exercise exercise) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.breathing,
      (r) => false,
      arguments: exercise.patternId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);

    return PageShell(
      currentRoute: AppRoutes.relaxation,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImages.yoga,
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
                              'RELAXATION EXERCISES',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Small practices, real calm',
                              style: AppTheme.heading(
                                isMobile ? 34 : 48,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Breathing patterns, mindfulness and quick '
                              'resets — each one opens the guided breathing '
                              'circle with step-by-step instructions below.',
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
              const SectionHeading(
                eyebrow: 'Choose your practice',
                title: 'What does your body need?',
              ),
              const SizedBox(height: 36),
              CardsGrid(
                children: [
                  for (final exercise in MockData.exercises)
                    _ExerciseCard(
                      exercise: exercise,
                      onStart: () => _openBreathing(context, exercise),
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

class _ExerciseCard extends StatefulWidget {
  final Exercise exercise;
  final VoidCallback onStart;

  const _ExerciseCard({required this.exercise, required this.onStart});

  @override
  State<_ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<_ExerciseCard> {
  bool _showSteps = false;

  @override
  Widget build(BuildContext context) {
    final exercise = widget.exercise;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            exercise.image,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      exercise.kind.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                        color: AppColors.forest,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.schedule_outlined,
                      size: 16,
                      color: AppColors.forest,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${exercise.minutes} min',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.forest,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(exercise.title, style: AppTheme.heading(24)),
                const SizedBox(height: 8),
                Text(
                  exercise.description,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.55,
                    color: AppColors.textMuted,
                  ),
                ),
                if (_showSteps) ...[
                  const SizedBox(height: 16),
                  for (int i = 0; i < exercise.steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: AppColors.sage,
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.deepGreen,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              exercise.steps[i],
                              style: const TextStyle(
                                fontSize: 14.5,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                const SizedBox(height: 18),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    PrimaryButton(
                      label: 'Start guided session',
                      icon: Icons.play_arrow,
                      onPressed: widget.onStart,
                    ),
                    SecondaryButton(
                      label: _showSteps ? 'Hide steps' : 'View steps',
                      onPressed: () => setState(() => _showSteps = !_showSteps),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
