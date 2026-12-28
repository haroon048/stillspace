import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../provider/favorites_provider.dart';
import '../../provider/journal_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';

/// 9. Daily Reflection — thought, affirmation, gratitude prompt,
/// reflection question, save + copy.
class DailyReflectionScreen extends StatefulWidget {
  const DailyReflectionScreen({super.key});

  @override
  State<DailyReflectionScreen> createState() => _DailyReflectionScreenState();
}

class _DailyReflectionScreenState extends State<DailyReflectionScreen> {
  final TextEditingController _answer = TextEditingController();
  int _offset = 0;

  @override
  void dispose() {
    _answer.dispose();
    super.dispose();
  }

  String _pick(List<String> items, int seed) {
    return items[(seed + _offset) % items.length];
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final daySeed = now.difference(DateTime(now.year)).inDays;
    final thought = _pick(MockData.dailyThoughts, daySeed);
    final affirmation = _pick(MockData.affirmations, daySeed);
    final gratitude = _pick(MockData.gratitudePrompts, daySeed);
    final question = _pick(MockData.reflectionQuestions, daySeed);
    final favorites = context.watch<FavoritesProvider>();
    final saved = favorites.isReflectionSaved(thought);
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);

    final reflectionText =
        'Daily Reflection — StillSpace\n\n'
        'Thought: $thought\n\n'
        'Affirmation: $affirmation\n\n'
        'Gratitude: $gratitude\n\n'
        'Question: $question'
        '${_answer.text.trim().isEmpty ? '' : '\n\nMy answer: ${_answer.text.trim()}'}';

    return PageShell(
      currentRoute: AppRoutes.reflection,
      children: [
        PageContainer(
          maxWidth: 980,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DAILY REFLECTION',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.2,
                  color: AppColors.forest,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Today, gently',
                style: AppTheme.heading(Responsive.isMobile(width) ? 36 : 46),
              ),
              const SizedBox(height: 10),
              const Text(
                'A new thought, affirmation and prompt every day. '
                'Write a line or two, save it, or copy it to share.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.55,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 34),

              // Thought hero card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: const DecorationImage(
                    image: AssetImage(AppImages.sunriseHills),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(isDesktop ? 44 : 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: AppColors.deepGreen.withValues(alpha: 0.55),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'THOUGHT OF THE DAY',
                        style: TextStyle(
                          color: AppColors.sand,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '“$thought”',
                        style: AppTheme.heading(
                          isDesktop ? 36 : 28,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          PrimaryButton(
                            label: saved ? 'Saved' : 'Save reflection',
                            icon: saved
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            light: true,
                            onPressed: () async {
                              await favorites.toggleReflection(thought);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      saved
                                          ? 'Removed from favorites.'
                                          : 'Saved to your favorites.',
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                          OutlinedButton.icon(
                            onPressed: () async {
                              await Clipboard.setData(
                                ClipboardData(text: reflectionText),
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Reflection copied to clipboard.',
                                    ),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.copy_outlined, size: 18),
                            label: const Text('Copy reflection'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.white,
                              side: const BorderSide(color: AppColors.white),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => setState(() => _offset++),
                            icon: const Icon(Icons.refresh, size: 18),
                            label: const Text('Another one'),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.sage,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _PromptCard(
                        icon: Icons.wb_sunny_outlined,
                        label: 'Affirmation',
                        text: affirmation,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _PromptCard(
                        icon: Icons.favorite_border,
                        label: 'Gratitude prompt',
                        text: gratitude,
                      ),
                    ),
                  ],
                )
              else ...[
                _PromptCard(
                  icon: Icons.wb_sunny_outlined,
                  label: 'Affirmation',
                  text: affirmation,
                ),
                const SizedBox(height: 20),
                _PromptCard(
                  icon: Icons.favorite_border,
                  label: 'Gratitude prompt',
                  text: gratitude,
                ),
              ],
              const SizedBox(height: 28),

              // Reflection question + answer
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.psychology_outlined,
                          color: AppColors.forest,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'REFLECTION QUESTION',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                            color: AppColors.forest,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(question, style: AppTheme.heading(26)),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _answer,
                      minLines: 4,
                      maxLines: 8,
                      decoration: const InputDecoration(
                        hintText: 'Write your answer here…',
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        PrimaryButton(
                          label: 'Save answer to journal',
                          icon: Icons.edit_note_outlined,
                          onPressed: () async {
                            if (_answer.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Write a line first, then save it.',
                                  ),
                                ),
                              );
                              return;
                            }
                            await context.read<JournalProvider>().addEntry(
                              title: 'Daily reflection',
                              body: '$question\n\n${_answer.text.trim()}',
                              category: 'Reflection',
                            );
                            _answer.clear();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Saved to your Quiet Journal on this device.',
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        SecondaryButton(
                          label: 'Copy with my answer',
                          icon: Icons.copy_outlined,
                          onPressed: () async {
                            await Clipboard.setData(
                              ClipboardData(text: reflectionText),
                            );
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Copied to clipboard.'),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PromptCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;

  const _PromptCard({
    required this.icon,
    required this.label,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppColors.sage.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.forest),
              const SizedBox(width: 10),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.forest,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            text,
            style: const TextStyle(
              fontSize: 17,
              height: 1.6,
              color: AppColors.deepGreen,
            ),
          ),
        ],
      ),
    );
  }
}
