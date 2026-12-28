/// A Virtual Escape scene (photo + matching ambient sound).
class EscapeScene {
  final String id;
  final String title;
  final String place;
  final String description;
  final String image;

  /// Id of the matching sound in MockData.sounds.
  final String soundId;

  const EscapeScene({
    required this.id,
    required this.title,
    required this.place,
    required this.description,
    required this.image,
    required this.soundId,
  });
}
