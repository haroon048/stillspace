/// A nature sound with a real, playable audio asset.
class SoundItem {
  final String id;
  final String name;
  final String description;
  final String image;

  /// Path of the bundled WAV loop, e.g. assets/audio/rain.wav
  final String audioAsset;

  const SoundItem({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.audioAsset,
  });
}
