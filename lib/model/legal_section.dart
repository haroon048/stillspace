/// One section of a legal page (Privacy / Terms).
class LegalSection {
  final String title;
  final List<String> paragraphs;
  final List<String> bullets;

  const LegalSection({
    required this.title,
    required this.paragraphs,
    this.bullets = const [],
  });
}
