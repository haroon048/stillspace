import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/escape_scene.dart';
import '../../../provider/sounds_provider.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_theme.dart';

/// Full-screen immersive scene with a slow Ken Burns zoom and an
/// optional matching ambient sound.
class ImmersiveScene extends StatefulWidget {
  final EscapeScene scene;

  const ImmersiveScene({super.key, required this.scene});

  @override
  State<ImmersiveScene> createState() => _ImmersiveSceneState();
}

class _ImmersiveSceneState extends State<ImmersiveScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _zoom;
  bool _soundOn = false;

  @override
  void initState() {
    super.initState();
    _zoom = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _zoom.dispose();
    super.dispose();
  }

  Future<void> _toggleSound() async {
    final sounds = context.read<SoundsProvider>();
    if (_soundOn) {
      await sounds.toggle(widget.scene.soundId);
      setState(() => _soundOn = false);
    } else {
      await sounds.play(widget.scene.soundId);
      setState(() => _soundOn = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scene = widget.scene;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _zoom,
            builder: (context, child) {
              final scale =
                  1.0 + 0.14 * Curves.easeInOut.transform(_zoom.value);
              return Transform.scale(scale: scale, child: child);
            },
            child: Image.asset(scene.image, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.25),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.55),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Material(
                        color: Colors.black.withValues(alpha: 0.35),
                        shape: const CircleBorder(),
                        child: IconButton(
                          tooltip: 'Close scene',
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: _toggleSound,
                        icon: Icon(
                          _soundOn ? Icons.volume_up : Icons.volume_off,
                          size: 18,
                        ),
                        label: Text(
                          _soundOn ? 'Ambient sound on' : 'Ambient sound off',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.4),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    scene.place.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.sand,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    scene.title,
                    style: AppTheme.heading(44, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Text(
                      '${scene.description} Stay as long as you like — '
                      'breathe slowly, and let your eyes rest.',
                      style: const TextStyle(
                        color: Color(0xFFE7EEE3),
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
