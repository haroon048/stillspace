import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/app_images.dart';
import '../../data/mock_data.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/cards_grid.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import '../../widgets/section_heading.dart';

/// 11. Digital Detox & Focus — focus timer, screen-free breaks,
/// mindful walking, mental break exercises.
class DetoxScreen extends StatefulWidget {
  const DetoxScreen({super.key});

  @override
  State<DetoxScreen> createState() => _DetoxScreenState();
}

class _DetoxScreenState extends State<DetoxScreen> {
  int _totalMinutes = 25;
  int _secondsLeft = 25 * 60;
  bool _running = false;
  bool _completed = false;
  Timer? _timer;
  final TextEditingController _customController = TextEditingController();

  @override
  void dispose() {
    _timer?.cancel();
    _customController.dispose();
    super.dispose();
  }

  void _setMinutes(int minutes) {
    if (minutes <= 0) return;
    _timer?.cancel();
    setState(() {
      _totalMinutes = minutes;
      _secondsLeft = minutes * 60;
      _running = false;
      _completed = false;
    });
  }

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }
    if (_completed) _setMinutes(_totalMinutes);
    setState(() {
      _running = true;
      _completed = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          _running = false;
          _completed = true;
          _timer?.cancel();
        }
      });
    });
  }

  void _reset() => _setMinutes(_totalMinutes);

  String get _timeLabel {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  double get _progress {
    final total = _totalMinutes * 60;
    if (total == 0) return 0;
    return 1 - (_secondsLeft / total);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    final isDesktop = Responsive.isDesktop(width);

    final timerCard = Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(painter: _RingPainter(progress: _progress)),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _completed ? 'Done' : _timeLabel,
                        style: AppTheme.heading(52),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _completed
                            ? 'Session complete — well done.'
                            : _running
                            ? 'Focusing… phone down, mind here.'
                            : '$_totalMinutes minute focus session',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              for (final minutes in [15, 25, 50, 90])
                ChoiceChip(
                  label: Text('$minutes min'),
                  selected: _totalMinutes == minutes && !_running,
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    color: _totalMinutes == minutes && !_running
                        ? AppColors.white
                        : AppColors.deepGreen,
                    fontWeight: FontWeight.w600,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  onSelected: _running ? null : (_) => _setMinutes(minutes),
                ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 280,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Custom minutes',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SecondaryButton(
                  label: 'Set',
                  onPressed: _running
                      ? null
                      : () {
                          final value = int.tryParse(
                            _customController.text.trim(),
                          );
                          if (value != null && value > 0 && value <= 480) {
                            _setMinutes(value);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Enter minutes between 1 and 480.',
                                ),
                              ),
                            );
                          }
                        },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              PrimaryButton(
                label: _running
                    ? 'Pause'
                    : (_completed ? 'Start again' : 'Start focus'),
                icon: _running ? Icons.pause : Icons.play_arrow,
                onPressed: _toggle,
              ),
              SecondaryButton(
                label: 'Reset',
                icon: Icons.restart_alt,
                onPressed: _reset,
              ),
            ],
          ),
          if (_completed) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.sage.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_outline, color: AppColors.forest),
                  SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      'Session complete. Stand up, look far away, '
                      'drink some water — you earned the break.',
                      style: TextStyle(color: AppColors.deepGreen),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );

    return PageShell(
      currentRoute: AppRoutes.detox,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImages.forestPath,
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
                              'DIGITAL DETOX & FOCUS',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Reclaim your attention',
                              style: AppTheme.heading(
                                isMobile ? 34 : 48,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Timed focus, screen-free breaks and mindful '
                              'walking — small boundaries that give your '
                              'mind its evenings back.',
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
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: timerCard),
                    const SizedBox(width: 36),
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionHeading(
                            eyebrow: 'Screen-free breaks',
                            title: 'Boundaries that actually work',
                          ),
                          const SizedBox(height: 26),
                          for (final idea in MockData.detoxIdeas) ...[
                            _IdeaRow(title: idea.title, text: idea.text),
                            const SizedBox(height: 16),
                          ],
                        ],
                      ),
                    ),
                  ],
                )
              else ...[
                timerCard,
                const SizedBox(height: 48),
                const SectionHeading(
                  eyebrow: 'Screen-free breaks',
                  title: 'Boundaries that actually work',
                ),
                const SizedBox(height: 26),
                for (final idea in MockData.detoxIdeas) ...[
                  _IdeaRow(title: idea.title, text: idea.text),
                  const SizedBox(height: 16),
                ],
              ],
              const SizedBox(height: 56),

              // Mindful walking
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.deepGreen,
                ),
                clipBehavior: Clip.antiAlias,
                child: isDesktop
                    ? Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Image.asset(
                              AppImages.meadow,
                              height: 520,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Expanded(flex: 6, child: _walkingText()),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            AppImages.meadow,
                            height: 240,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          _walkingText(),
                        ],
                      ),
              ),
              const SizedBox(height: 56),

              const SectionHeading(
                eyebrow: 'Mental break exercises',
                title: 'Reset in five minutes or less',
              ),
              const SizedBox(height: 34),
              CardsGrid(
                children: [
                  for (final item in MockData.mentalBreaks)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.self_improvement_outlined,
                                color: AppColors.forest,
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.sage.withValues(alpha: 0.7),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  '${item.minutes} min',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.deepGreen,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(item.title, style: AppTheme.heading(22)),
                          const SizedBox(height: 8),
                          Text(
                            item.text,
                            style: const TextStyle(
                              fontSize: 14.5,
                              height: 1.55,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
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

  Widget _walkingText() {
    return Padding(
      padding: const EdgeInsets.all(36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'MINDFUL WALKING',
            style: TextStyle(
              color: AppColors.sand,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Walk like you have nowhere to be',
            style: AppTheme.heading(30, color: AppColors.white),
          ),
          const SizedBox(height: 22),
          for (int i = 0; i < MockData.walkingGuide.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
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
                      MockData.walkingGuide[i],
                      style: const TextStyle(
                        color: Color(0xFFDCE6D8),
                        fontSize: 15,
                        height: 1.55,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _IdeaRow extends StatelessWidget {
  final String title;
  final String text;

  const _IdeaRow({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.phone_android_outlined, color: AppColors.forest),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepGreen,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.55,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;

  const _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 10;
    final background = Paint()
      ..color = AppColors.sage
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    final foreground = Paint()
      ..color = AppColors.forest
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, background);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress.clamp(0, 1),
      false,
      foreground,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
