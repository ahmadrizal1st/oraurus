import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/storage_service.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../domain/pomodoro_config.dart';

final pomodoroConfigProvider =
    StateNotifierProvider<PomodoroConfigNotifier, PomodoroConfig>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return PomodoroConfigNotifier(storage).._load();
});

class PomodoroConfigNotifier extends StateNotifier<PomodoroConfig> {
  final StorageService _storage;

  PomodoroConfigNotifier(this._storage) : super(const PomodoroConfig());

  void _load() {
    state = _storage.getPomodoroConfig();
  }

  void _persist() {
    _storage.savePomodoroConfig(state);
  }

  void setFocusMinutes(int minutes) {
    state = state.copyWith(focusMinutes: minutes.clamp(10, 60));
    _persist();
  }

  void setShortBreakMinutes(int minutes) {
    state = state.copyWith(shortBreakMinutes: minutes.clamp(1, 15));
    _persist();
  }

  void setLongBreakMinutes(int minutes) {
    state = state.copyWith(longBreakMinutes: minutes.clamp(5, 30));
    _persist();
  }

  void setSessionsPerSet(int count) {
    state = state.copyWith(sessionsPerSet: count.clamp(2, 10));
    _persist();
  }

  void toggleAutoStartBreaks() {
    state = state.copyWith(autoStartBreaks: !state.autoStartBreaks);
    _persist();
  }

  void toggleAutoStartFocus() {
    state = state.copyWith(autoStartFocus: !state.autoStartFocus);
    _persist();
  }

  void resetToDefaults() {
    state = const PomodoroConfig();
    _persist();
  }
}
