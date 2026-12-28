import 'package:flutter/material.dart';

import '../../../data/mock_data.dart';
import '../../../model/mood_suggestion.dart';
import '../../../routes.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/app_buttons.dart';

/// "How are you feeling?" interactive mood check-in.
class MoodCheckin extends StatefulWidget {
  const MoodCheckin({super.key});

  @override
  State<MoodCheckin> createState() => _MoodCheckinState();
}

class _MoodCheckinState extends State<MoodCheckin> {
  String? _selected;

  static const Map<String, IconData> _icons = {
    'stressed': Icons.bolt_outlined,
    'tired': Icons.bedtime_outlined,
    'anxious': Icons.waves_outlined,
    'sad': Icons.cloud_outlined,
    'calm': Icons.spa_outlined,
    'focused': Icons.center_focus_strong_outlined,
  };

  void _openSuggestion(MoodSuggestion suggestion) {
    switch (suggestion.route) {
      case 'breathing':
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.breathing,
          (r) => false,
          arguments: suggestion.argument,
        );
      case 'story':
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.story, arguments: suggestion.argument);
      case 'sleep':
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.sleep, (r) => false);
      case 'sounds':
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.sounds, (r) => false);
      case 'escape':
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.escape, (r) => false);
      case 'detox':
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.detox, (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final suggestion = _selected == null
        ? null
        : MockData.moodSuggestions[_selected];
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepGreen.withValues(alpha: 0.06),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('How are you feeling right now?', style: AppTheme.heading(26)),
          const SizedBox(height: 6),
          const Text(
            'Choose the closest one — we will suggest a gentle next step.',
            style: TextStyle(color: AppColors.textMuted, fontSize: 15),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final entry in MockData.moodSuggestions.entries)
                ChoiceChip(
                  avatar: Icon(
                    _icons[entry.key],
                    size: 18,
                    color: _selected == entry.key
                        ? AppColors.white
                        : AppColors.forest,
                  ),
                  label: Text(entry.value.label),
                  selected: _selected == entry.key,
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    color: _selected == entry.key
                        ? AppColors.white
                        : AppColors.deepGreen,
                    fontWeight: FontWeight.w600,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  onSelected: (_) => setState(() => _selected = entry.key),
                ),
            ],
          ),
          if (suggestion != null) ...[
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.sage.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    suggestion.message,
                    style: const TextStyle(
                      fontSize: 15.5,
                      height: 1.55,
                      color: AppColors.deepGreen,
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: suggestion.cta,
                    icon: Icons.arrow_forward,
                    onPressed: () => _openSuggestion(suggestion),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
