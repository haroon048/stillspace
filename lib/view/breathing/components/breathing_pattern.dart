/// One phase of a breathing pattern (e.g. Breathe in, 4 seconds).
class BreathingPhase {
  final String label;
  final int seconds;

  /// Circle scale at the end of this phase (1.0 = fully expanded).
  final double targetScale;

  const BreathingPhase(this.label, this.seconds, this.targetScale);
}

/// A named breathing pattern: box, calm or 4-7-8.
class BreathingPattern {
  final String id;
  final String name;
  final String description;
  final List<BreathingPhase> phases;

  const BreathingPattern({
    required this.id,
    required this.name,
    required this.description,
    required this.phases,
  });

  int get cycleSeconds => phases.fold(0, (sum, p) => sum + p.seconds);
}

const List<BreathingPattern> breathingPatterns = [
  BreathingPattern(
    id: 'box',
    name: 'Box Breathing',
    description: '4 · 4 · 4 · 4 — steady and focusing',
    phases: [
      BreathingPhase('Breathe in', 4, 1.0),
      BreathingPhase('Hold', 4, 1.0),
      BreathingPhase('Breathe out', 4, 0.55),
      BreathingPhase('Hold', 4, 0.55),
    ],
  ),
  BreathingPattern(
    id: 'calm',
    name: 'Calm Breathing',
    description: '4 · 4 · 6 — longer exhale, deeper calm',
    phases: [
      BreathingPhase('Breathe in', 4, 1.0),
      BreathingPhase('Hold', 4, 1.0),
      BreathingPhase('Breathe out', 6, 0.55),
    ],
  ),
  BreathingPattern(
    id: '478',
    name: '4-7-8 Wind Down',
    description: '4 · 7 · 8 — for evenings and sleep',
    phases: [
      BreathingPhase('Breathe in', 4, 1.0),
      BreathingPhase('Hold', 7, 1.0),
      BreathingPhase('Breathe out', 8, 0.55),
    ],
  ),
];

BreathingPattern patternById(String? id) {
  return breathingPatterns.firstWhere(
    (p) => p.id == id,
    orElse: () => breathingPatterns[1],
  );
}
