import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/sound_item.dart';
import '../../../provider/favorites_provider.dart';
import '../../../provider/sounds_provider.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/favorite_button.dart';

/// One nature sound: photo, play/pause, mixer volume slider, favorite.
class SoundCard extends StatelessWidget {
  final SoundItem sound;
  final bool dark;

  const SoundCard({super.key, required this.sound, this.dark = false});

  @override
  Widget build(BuildContext context) {
    final sounds = context.watch<SoundsProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final playing = sounds.isPlaying(sound.id);

    return Container(
      decoration: BoxDecoration(
        color: dark ? AppColors.nightCard : AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: playing
              ? AppColors.forest
              : (dark
                    ? Colors.white.withValues(alpha: 0.08)
                    : AppColors.border),
          width: playing ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AppImage(
                sound.image,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 12,
                right: 12,
                child: FavoriteButton(
                  isFavorite: favorites.isSoundFavorite(sound.id),
                  onPressed: () => favorites.toggleSound(
                    sound.id,
                    title: sound.name,
                    image: sound.image,
                  ),
                  tooltip: 'Favorite sound',
                ),
              ),
              if (playing)
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.forest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.graphic_eq,
                          size: 15,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Playing',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        sound.name,
                        style: AppTheme.heading(
                          22,
                          color: dark
                              ? AppColors.nightText
                              : AppColors.deepGreen,
                        ),
                      ),
                    ),
                    Material(
                      color: playing ? AppColors.sand : AppColors.forest,
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: playing ? 'Pause' : 'Play',
                        onPressed: () async {
                          try {
                            await sounds.toggle(sound.id);
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            }
                          }
                        },
                        icon: Icon(
                          playing ? Icons.pause : Icons.play_arrow,
                          color: playing
                              ? AppColors.deepGreen
                              : AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  sound.description,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: dark ? AppColors.nightMuted : AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.volume_down_outlined,
                      size: 19,
                      color: dark ? AppColors.nightMuted : AppColors.forest,
                    ),
                    Expanded(
                      child: Slider(
                        value: sounds.volumeOf(sound.id),
                        onChanged: (value) =>
                            sounds.setSoundVolume(sound.id, value),
                      ),
                    ),
                    Icon(
                      Icons.volume_up_outlined,
                      size: 19,
                      color: dark ? AppColors.nightMuted : AppColors.forest,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
