/// A bedtime story for the Sleep Corner.
class SleepStory {
  final String id;
  final String title;
  final int minutes;
  final String image;
  final List<String> body;

  const SleepStory({
    required this.id,
    required this.title,
    required this.minutes,
    required this.image,
    required this.body,
  });
}
