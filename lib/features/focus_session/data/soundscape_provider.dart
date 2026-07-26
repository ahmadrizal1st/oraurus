import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/storage_service.dart';
import '../../blocklist/data/blocklist_provider.dart' show storageServiceProvider;
import '../domain/focus_sound.dart';
import 'soundscape_service.dart';

final soundscapeServiceProvider = Provider<SoundscapeService>((ref) {
  final service = SoundscapeService();
  ref.onDispose(() => service.dispose());
  return service;
});

final soundscapeProvider = StateNotifierProvider<SoundscapeNotifier, FocusSound>(
  (ref) {
    final storage = ref.watch(storageServiceProvider);
    final initial = FocusSound.fromString(storage.getSelectedSound());
    return SoundscapeNotifier(ref, storage, initial);
  },
);

class SoundscapeNotifier extends StateNotifier<FocusSound> {
  final StorageService _storage;
  final Ref _ref;

  SoundscapeNotifier(this._ref, this._storage, FocusSound initial)
      : super(initial);

  Future<void> selectSound(FocusSound sound) async {
    state = sound;
    await _storage.saveSelectedSound(sound.name);
    final service = _ref.read(soundscapeServiceProvider);
    if (sound == FocusSound.none) {
      await service.stop();
    } else {
      await service.play(sound, volume: _storage.getSoundVolume());
    }
  }

  Future<void> setVolume(double volume) async {
    await _storage.saveSoundVolume(volume);
    await _ref.read(soundscapeServiceProvider).setVolume(volume);
  }
}
