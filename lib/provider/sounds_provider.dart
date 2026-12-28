import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../model/sound_item.dart';
import '../services/analytics_service.dart';
import '../services/auth_errors.dart';

/// Nature sounds engine.
///
/// Each sound has its own [AudioPlayer] so sounds can be layered
/// (mixed) together. Audio files are real bundled WAV loops in
/// assets/audio/ — they genuinely play in the browser.
class SoundsProvider extends ChangeNotifier {
  final AnalyticsService? _analytics;
  List<SoundItem> _catalogue = MockData.sounds;

  SoundsProvider({this._analytics});

  /// ContentProvider keeps this in sync with Firestore sounds.
  void updateCatalogue(List<SoundItem> sounds) {
    if (sounds.isNotEmpty) _catalogue = sounds;
  }

  List<SoundItem> get catalogue => _catalogue;

  final Map<String, AudioPlayer> _players = {};
  final Set<String> _playing = <String>{};
  final Map<String, double> _volumes = {};
  double _masterVolume = 0.8;
  Timer? _sleepTimer;
  int? _sleepMinutesLeft;

  Set<String> get playingIds => _playing;
  double get masterVolume => _masterVolume;
  int? get sleepMinutesLeft => _sleepMinutesLeft;
  bool get anyPlaying => _playing.isNotEmpty;

  bool isPlaying(String id) => _playing.contains(id);
  double volumeOf(String id) => _volumes[id] ?? 0.7;

  AudioPlayer _playerFor(String id) {
    return _players.putIfAbsent(id, () {
      final player = AudioPlayer();
      player.setReleaseMode(ReleaseMode.loop);
      return player;
    });
  }

  SoundItem _soundFor(String id) {
    return _catalogue.firstWhere(
      (s) => s.id == id,
      orElse: () => MockData.sounds.firstWhere((s) => s.id == id),
    );
  }

  Future<void> toggle(String id) async {
    if (_playing.contains(id)) {
      await _playerFor(id).pause();
      _playing.remove(id);
    } else {
      await _start(id);
    }
    notifyListeners();
  }

  Future<void> play(String id) async {
    if (_playing.contains(id)) return;
    await _start(id);
    notifyListeners();
  }

  Future<void> _start(String id) async {
    final player = _playerFor(id);
    final sound = _soundFor(id);
    await player.setVolume(volumeOf(id) * _masterVolume);
    try {
      if (sound.hasRemoteAudio) {
        // Firebase Storage download URL.
        await player.play(UrlSource(sound.audioUrl));
      } else if (sound.audioAsset.isNotEmpty) {
        // Bundled loop; audioplayers wants no leading "assets/".
        await player.play(
          AssetSource(sound.audioAsset.replaceFirst('assets/', '')),
        );
      } else {
        throw const AppException(
          'This sound is not available yet. Please try another one.',
        );
      }
    } on AppException {
      rethrow;
    } catch (_) {
      // Graceful failure: remote audio missing/unreachable.
      throw const AppException(
        'This sound could not be played right now. '
        'Please check your connection and try again.',
      );
    }
    _playing.add(id);
    await _analytics?.logSoundPlay(id);
  }

  Future<void> stopAll() async {
    for (final id in _playing.toList()) {
      await _playerFor(id).pause();
    }
    _playing.clear();
    cancelSleepTimer(notify: false);
    notifyListeners();
  }

  Future<void> setSoundVolume(String id, double volume) async {
    _volumes[id] = volume;
    if (_playing.contains(id)) {
      await _playerFor(id).setVolume(volume * _masterVolume);
    }
    notifyListeners();
  }

  Future<void> setMasterVolume(double volume) async {
    _masterVolume = volume;
    for (final id in _playing) {
      await _playerFor(id).setVolume(volumeOf(id) * _masterVolume);
    }
    notifyListeners();
  }

  /// Sleep timer: stops every sound after [minutes].
  void startSleepTimer(int minutes) {
    cancelSleepTimer(notify: false);
    _sleepMinutesLeft = minutes;
    _sleepTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      final left = (_sleepMinutesLeft ?? 1) - 1;
      if (left <= 0) {
        timer.cancel();
        _sleepMinutesLeft = null;
        stopAll();
      } else {
        _sleepMinutesLeft = left;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void cancelSleepTimer({bool notify = true}) {
    _sleepTimer?.cancel();
    _sleepTimer = null;
    _sleepMinutesLeft = null;
    if (notify) notifyListeners();
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    for (final player in _players.values) {
      player.dispose();
    }
    super.dispose();
  }
}
