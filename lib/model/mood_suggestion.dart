/// What StillSpace suggests after a mood check-in.
class MoodSuggestion {
  final String label;
  final String message;
  final String cta;

  /// Route key understood by the home screen (e.g. 'breathing', 'sleep').
  final String route;

  /// Optional argument, e.g. a breathing pattern id or a story id.
  final String argument;

  const MoodSuggestion({
    required this.label,
    required this.message,
    required this.cta,
    required this.route,
    this.argument = '',
  });
}
