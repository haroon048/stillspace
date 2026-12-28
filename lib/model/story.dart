/// A peaceful reading story.
class Story {
  final String id;
  final String title;
  final String category;
  final String excerpt;
  final int minutes;
  final String image;
  final bool featured;
  final String author;
  final List<String> body;

  const Story({
    required this.id,
    required this.title,
    required this.category,
    required this.excerpt,
    required this.minutes,
    required this.image,
    this.featured = false,
    required this.author,
    required this.body,
  });
}
