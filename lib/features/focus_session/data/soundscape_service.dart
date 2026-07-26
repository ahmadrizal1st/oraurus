import 'package:audioplayers/audioplayers.dart';
import '../domain/focus_sound.dart';

class SoundscapeService {
  AudioPlayer? _player;
  FocusSound _currentSound = FocusSound.none;
  double _volume = 0.5;

  FocusSound get currentSound => _currentSound;

  void dispose() {
    _player?.dispose();
    _player = null;
  }

  Future<void> play(FocusSound sound, {double volume = 0.5}) async {
    if (sound == FocusSound.none) {
      await stop();
      return;
    }

    final path = sound.assetPath;
    if (path == null) {
      await stop();
      return;
    }

    if (_player == null) {
      _player = AudioPlayer();
      _player!.setReleaseMode(ReleaseMode.loop);
    }

    if (_currentSound == sound && _player!.state == PlayerState.playing) {
      return;
    }

    _currentSound = sound;
    _volume = volume;
    await _player!.setVolume(volume);
    await _player!.stop();
    await _player!.play(AssetSource(path.replaceFirst('assets/', '')));
  }

  Future<void> pause() async {
    if (_player != null && _player!.state == PlayerState.playing) {
      await _player!.pause();
    }
  }

  Future<void> resume() async {
    if (_player != null &&
        _player!.state == PlayerState.paused &&
        _currentSound != FocusSound.none) {
      await _player!.resume();
    }
  }

  Future<void> stop() async {
    if (_player != null) {
      await _player!.stop();
      _currentSound = FocusSound.none;
    }
  }

  Future<void> setVolume(double volume) async {
    _volume = volume;
    if (_player != null) {
      await _player!.setVolume(volume);
    }
  }

  bool get isPlaying => _player?.state == PlayerState.playing;
  double get volume => _volume;
}
