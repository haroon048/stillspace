import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/content_provider.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../model/sleep_story.dart';
import '../../provider/sounds_provider.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';
import '../sounds/components/sound_card.dart';

/// 10. Sleep Corner — dark theme, bedtime stories, sleep sounds,
/// sleep timer, night breathing, dim mode.
class SleepCornerScreen extends StatefulWidget {
  const SleepCornerScreen({super.key});

  @override
  State<SleepCornerScreen> createState() => _SleepCornerScreenState();
}

class _SleepCornerScreenState extends State<SleepCornerScreen> {
  bool _dimMode = false;
  SleepStory? _openStory;

  @override
  Widget build(BuildContext context) {
    final sounds = context.watch<SoundsProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    final sleepSounds = context
        .watch<ContentProvider>()
        .sounds
        .where((s) => ['rain', 'ocean', 'night', 'fireplace'].contains(s.id))
        .toList();

    return Stack(
      children: [
        PageShell(
          currentRoute: AppRoutes.sleep,
          dark: true,
          children: [
            Stack(
              children: [
                Image.asset(
                  AppImages.nightStars,
                  height: isMobile ? 340 : 430,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [AppColors.nightBackground, Colors.transparent],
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
                                  'SLEEP CORNER',
                                  style: TextStyle(
                                    color: AppColors.sand,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2.2,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'The day is done.\nRest now.',
                                  style: AppTheme.heading(
                                    isMobile ? 36 : 50,
                                    color: AppColors.nightText,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  'Bedtime stories, soft night sounds and '
                                  'slow breathing — everything here is '
                                  'designed to get quieter.',
                                  style: TextStyle(
                                    color: AppColors.nightMuted,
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
                  // Dim mode + sleep timer bar
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.nightCard,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Wrap(
                      spacing: 36,
                      runSpacing: 20,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.nightlight_round_outlined,
                              color: AppColors.sand,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Dim mode',
                                  style: AppTheme.heading(
                                    20,
                                    color: AppColors.nightText,
                                  ),
                                ),
                                const Text(
                                  'Extra-dark screen for bedtime',
                                  style: TextStyle(
                                    color: AppColors.nightMuted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 14),
                            Switch(
                              value: _dimMode,
                              activeThumbColor: AppColors.sand,
                              onChanged: (value) =>
                                  setState(() => _dimMode = value),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              sounds.sleepMinutesLeft != null
                                  ? 'Sleep timer: sounds stop in '
                                        '${sounds.sleepMinutesLeft} min'
                                  : 'Sleep timer',
                              style: AppTheme.heading(
                                20,
                                color: AppColors.nightText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Audio really stops when the timer ends.',
                              style: TextStyle(
                                color: AppColors.nightMuted,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                for (final minutes in [5, 15, 30, 45, 60])
                                  ChoiceChip(
                                    label: Text('$minutes min'),
                                    selected:
                                        sounds.sleepMinutesLeft == minutes,
                                    showCheckmark: false,
                                    backgroundColor: AppColors.nightBackground,
                                    selectedColor: AppColors.sand,
                                    labelStyle: TextStyle(
                                      color: sounds.sleepMinutesLeft == minutes
                                          ? AppColors.deepGreen
                                          : AppColors.nightText,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    side: BorderSide(
                                      color: Colors.white.withValues(
                                        alpha: 0.15,
                                      ),
                                    ),
                                    onSelected: (_) =>
                                        sounds.startSleepTimer(minutes),
                                  ),
                                if (sounds.sleepMinutesLeft != null)
                                  TextButton(
                                    onPressed: sounds.cancelSleepTimer,
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.sand,
                                    ),
                                    child: const Text('Cancel timer'),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 52),

                  // Bedtime stories
                  const SectionHeading(
                    eyebrow: 'Bedtime stories',
                    title: 'Slow stories for heavy eyelids',
                    subtitle:
                        'Read one in bed, or let someone read it to you. '
                        'Tap a story to open it here.',
                    dark: true,
                  ),
                  const SizedBox(height: 34),
                  CardsGrid(
                    children: [
                      for (final story in MockData.sleepStories)
                        _SleepStoryCard(
                          story: story,
                          isOpen: _openStory?.id == story.id,
                          onTap: () => setState(() {
                            _openStory = _openStory?.id == story.id
                                ? null
                                : story;
                          }),
                        ),
                    ],
                  ),
                  if (_openStory != null) ...[
                    const SizedBox(height: 28),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isMobile ? 26 : 40),
                      decoration: BoxDecoration(
                        color: AppColors.nightCard,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _openStory!.title,
                                  style: AppTheme.heading(
                                    30,
                                    color: AppColors.nightText,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Close story',
                                icon: const Icon(
                                  Icons.close,
                                  color: AppColors.nightMuted,
                                ),
                                onPressed: () =>
                                    setState(() => _openStory = null),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${_openStory!.minutes} minute bedtime story',
                            style: const TextStyle(
                              color: AppColors.sand,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 22),
                          for (final paragraph in _openStory!.body) ...[
                            Text(
                              paragraph,
                              style: const TextStyle(
                                fontSize: 17,
                                height: 1.85,
                                color: AppColors.nightText,
                              ),
                            ),
                            const SizedBox(height: 22),
                          ],
                          const Text(
                            'Sleep well. 🌙',
                            style: TextStyle(
                              fontStyle: FontStyle.italic,
                              color: AppColors.nightMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 56),

                  // Sleep sounds
                  const SectionHeading(
                    eyebrow: 'Sleep sounds',
                    title: 'Soft sounds for the night',
                    subtitle:
                        'Layer them, set the sleep timer above, and let '
                        'the room get quiet on its own.',
                    dark: true,
                  ),
                  const SizedBox(height: 34),
                  CardsGrid(
                    children: [
                      for (final sound in sleepSounds)
                        SoundCard(sound: sound, dark: true),
                    ],
                  ),
                  const SizedBox(height: 56),

                  // Night breathing
                  const _NightBreathing(),
                ],
              ),
            ),
          ],
        ),
        // Dim mode overlay (does not block touches except the switch
        // area is under it too — keep alpha gentle and provide a
        // floating button to turn it off).
        if (_dimMode) ...[
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FilledButton.icon(
              onPressed: () => setState(() => _dimMode = false),
              icon: const Icon(Icons.wb_sunny_outlined, size: 18),
              label: const Text('Dim mode off'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.nightCard,
                foregroundColor: AppColors.sand,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SleepStoryCard extends StatelessWidget {
  final SleepStory story;
  final bool isOpen;
  final VoidCallback onTap;

  const _SleepStoryCard({
    required this.story,
    required this.isOpen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.nightCard,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isOpen
                  ? AppColors.sand
                  : Colors.white.withValues(alpha: 0.08),
              width: isOpen ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                story.image,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title,
                      style: AppTheme.heading(22, color: AppColors.nightText),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.bedtime_outlined,
                          size: 16,
                          color: AppColors.sand,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${story.minutes} min',
                          style: const TextStyle(
                            color: AppColors.sand,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          isOpen ? 'Close' : 'Read tonight',
                          style: const TextStyle(
                            color: AppColors.nightText,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        Icon(
                          isOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: 18,
                          color: AppColors.nightText,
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

/// Small 4-7-8 night breathing guide with a pulsing moon.
class _NightBreathing extends StatefulWidget {
  const _NightBreathing();

  @override
  State<_NightBreathing> createState() => _NightBreathingState();
}

class _NightBreathingState extends State<_NightBreathing> {
  static const List<(String, int)> _phases = [
    ('Breathe in', 4),
    ('Hold', 7),
    ('Breathe out', 8),
  ];

  Timer? _timer;
  bool _running = false;
  int _phase = 0;
  int _left = 4;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    setState(() {
      _running = true;
      _phase = 0;
      _left = _phases[0].$2;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _left--;
        if (_left <= 0) {
          _phase = (_phase + 1) % _phases.length;
          _left = _phases[_phase].$2;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.nightCard,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          AnimatedScale(
            scale: _running && _phase == 0
                ? 1.25
                : (_running && _phase == 2 ? 0.85 : 1.0),
            duration: Duration(seconds: _phases[_phase].$2),
            curve: Curves.easeInOut,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.sand.withValues(alpha: 0.2),
                border: Border.all(color: AppColors.sand, width: 2),
              ),
              child: const Icon(
                Icons.nightlight_round,
                color: AppColors.sand,
                size: 48,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Night breathing · 4-7-8',
            style: AppTheme.heading(26, color: AppColors.nightText),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            _running
                ? '${_phases[_phase].$1} — $_left'
                : 'In for 4, hold for 7, out for 8. '
                      'Four cycles is usually enough to feel sleepy.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.nightMuted,
              fontSize: 15.5,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _toggle,
            icon: Icon(_running ? Icons.pause : Icons.play_arrow),
            label: Text(_running ? 'Pause' : 'Begin night breathing'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.sand,
              foregroundColor: AppColors.deepGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
