import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Round heart button used on cards.
class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;
  final String tooltip;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.tooltip = 'Save to favorites',
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white.withValues(alpha: 0.92),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: 20,
          color: isFavorite ? const Color(0xFFB85450) : AppColors.forest,
        ),
      ),
    );
  }
}
