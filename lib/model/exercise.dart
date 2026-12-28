/// A relaxation exercise (breathing, mindfulness, quick reset).
class Exercise {
  final String id;
  final String title;
  final String kind;
  final int minutes;
  final String description;
  final String image;

  /// Which breathing pattern to open: 'box', 'calm' or '478'.
  final String patternId;
  final List<String> steps;

  const Exercise({
    required this.id,
    required this.title,
    required this.kind,
    required this.minutes,
    required this.description,
    required this.image,
    required this.patternId,
    required this.steps,
  });
}
