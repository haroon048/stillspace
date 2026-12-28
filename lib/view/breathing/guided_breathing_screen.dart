import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/app_images.dart';
import '../../routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/page_shell.dart';
import '../../widgets/responsive.dart';
import 'components/breathing_pattern.dart';

/// 5. Guided Breathing — animated circle synced to the pattern phases.
class GuidedBreathingScreen extends StatefulWidget {
  final String? initialPatternId;

  const GuidedBreathingScreen({super.key, this.initialPatternId});

  @override
  State<GuidedBreathingScreen> createState() => _GuidedBreathingScreenState();
}

class _GuidedBreathingScreenState extends State<GuidedBreathingScreen>
    with SingleTickerProviderStateMixin {
  late BreathingPattern _pattern;
  late final AnimationController _controller;
  Timer? _ticker;

  bool _running = false;
  int _phaseIndex = 0;
  int _secondsLeftInPhase = 0;
  int _cycles = 0;
  int _sessionSeconds = 0;
  double _fromScale = 0.55;
  double _toScale = 0.55;

  @override
  void initState() {
    super.initState();
    _pattern = patternById(widget.initialPatternId);
    _controller = AnimationController(vsync: this);
    _resetState();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _resetState() {
    _phaseIndex = 0;
    _secondsLeftInPhase = _pattern.phases.first.seconds;
    _cycles = 0;
    _sessionSeconds = 0;
    _fromScale = 0.55;
    _toScale = 0.55;
    _controller.value = 0;
  }

  void _selectPattern(BreathingPattern pattern) {
    _pause();
    setState(() {
      _pattern = pattern;
      _resetState();
    });
  }

  void _start() {
    if (_running) return;
    setState(() => _running = true);
    _animateCurrentPhase();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _sessionSeconds++;
        _secondsLeftInPhase--;
        if (_secondsLeftInPhase <= 0) {
          _advancePhase();
        }
      });
    });
  }

  void _advancePhase() {
    _phaseIndex++;
    if (_phaseIndex >= _pattern.phases.length) {
      _phaseIndex = 0;
      _cycles++;
    }
    _secondsLeftInPhase = _pattern.phases[_phaseIndex].seconds;
    _animateCurrentPhase();
  }

  void _animateCurrentPhase() {
    final phase = _pattern.phases[_phaseIndex];
    _fromScale = _currentScale;
    _toScale = phase.targetScale;
    _controller.duration = Duration(seconds: phase.seconds);
    _controller.forward(from: 0);
  }

  double get _currentScale {
    final t = Curves.easeInOut.transform(_controller.value);
    return _fromScale + (_toScale - _fromScale) * t;
  }

  void _pause() {
    _ticker?.cancel();
    _ticker = null;
    _controller.stop();
    if (mounted) setState(() => _running = false);
  }

  void _reset() {
    _pause();
    setState(_resetState);
  }

  String get _sessionLabel {
    final m = (_sessionSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (_sessionSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(width);
    final phase = _pattern.phases[_phaseIndex];
    final circleSize = isMobile ? 240.0 : 300.0;

    return PageShell(
      currentRoute: AppRoutes.breathing,
      children: [
        PageContainer(
          maxWidth: 980,
          child: Column(
            children: [
              Text(
                'GUIDED BREATHING',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.2,
                  color: AppColors.forest,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Follow the circle, nothing else',
                textAlign: TextAlign.center,
                style: AppTheme.heading(isMobile ? 34 : 44),
              ),
              const SizedBox(height: 12),
              const Text(
                'Breathe in as it grows, out as it softens. '
                'If you ever feel dizzy, pause and breathe normally.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.55,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 30),

              // Pattern selector
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  for (final pattern in breathingPatterns)
                    ChoiceChip(
                      label: Text(pattern.name),
                      selected: pattern.id == _pattern.id,
                      showCheckmark: false,
                      labelStyle: TextStyle(
                        color: pattern.id == _pattern.id
                            ? AppColors.white
                            : AppColors.deepGreen,
                        fontWeight: FontWeight.w600,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      onSelected: (_) => _selectPattern(pattern),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                _pattern.description,
                style: const TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 36),

              // Animated breathing circle over a calm photo
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 44),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  image: const DecorationImage(
                    image: AssetImage(AppImages.lakeDock),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: circleSize,
                      height: circleSize,
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          final scale = _running || _sessionSeconds > 0
                              ? _currentScale
                              : 0.62;
                          return Center(
                            child: Container(
                              width: circleSize * scale,
                              height: circleSize * scale,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.sage.withValues(alpha: 0.88),
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.deepGreen.withValues(
                                      alpha: 0.25,
                                    ),
                                    blurRadius: 40,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _running || _sessionSeconds > 0
                                          ? phase.label
                                          : 'Ready?',
                                      style: AppTheme.heading(24),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _running || _sessionSeconds > 0
                                          ? '$_secondsLeftInPhase'
                                          : 'Press start',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.forest,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 30),
                    Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        if (!_running)
                          PrimaryButton(
                            label: _sessionSeconds == 0 ? 'Start' : 'Resume',
                            icon: Icons.play_arrow,
                            onPressed: _start,
                          )
                        else
                          PrimaryButton(
                            label: 'Pause',
                            icon: Icons.pause,
                            onPressed: _pause,
                          ),
                        SecondaryButton(
                          label: 'Reset',
                          icon: Icons.restart_alt,
                          onPressed: _reset,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Session stats
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _StatCard(
                    label: 'Session time',
                    value: _sessionLabel,
                    icon: Icons.schedule_outlined,
                  ),
                  _StatCard(
                    label: 'Cycles completed',
                    value: '$_cycles',
                    icon: Icons.autorenew,
                  ),
                  _StatCard(
                    label: 'Current phase',
                    value: phase.label,
                    icon: Icons.air,
                  ),
                ],
              ),
              const SizedBox(height: 28),
              TextButton.icon(
                onPressed: () => Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(AppRoutes.relaxation, (r) => false),
                icon: const Icon(Icons.arrow_back, size: 18),
                label: const Text('All relaxation exercises'),
                style: TextButton.styleFrom(foregroundColor: AppColors.forest),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.forest),
          const SizedBox(height: 10),
          Text(value, style: AppTheme.heading(24)),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
