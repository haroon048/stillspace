import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Image that works for both bundled assets and remote URLs
/// (Firebase Storage download URLs / Firestore coverImage fields).
/// Same look as the Image.asset calls it replaces.
class AppImage extends StatelessWidget {
  final String source;
  final double? height;
  final double? width;
  final BoxFit fit;

  const AppImage(
    this.source, {
    super.key,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
  });

  bool get _isNetwork => source.startsWith('http');

  Widget _placeholder() {
    return Container(
      height: height,
      width: width,
      color: AppColors.sage,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, color: AppColors.forest),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (source.isEmpty) return _placeholder();
    if (_isNetwork) {
      return Image.network(
        source,
        height: height,
        width: width,
        fit: fit,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _placeholder(),
        errorBuilder: (context, error, stack) => _placeholder(),
      );
    }
    return Image.asset(
      source,
      height: height,
      width: width,
      fit: fit,
      errorBuilder: (context, error, stack) => _placeholder(),
    );
  }
}
