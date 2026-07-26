import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import '../domain/focus_session.dart';
import '../domain/pomodoro_config.dart';
import '../domain/focus_sound.dart';
import '../../stats/domain/focus_session_log.dart';
import '../../../core/services/blocking_service.dart';
import '../../../core/services/haptic_service.dart';
import '../../profile/data/user_profile_provider.dart';
import '../../blocklist/data/blocklist_provider.dart';
import 'pomodoro_config_provider.dart';
import 'soundscape_provider.dart';
import 'soundscape_service.dart';

final hapticServiceProvider = Provider<HapticService>((ref) {
  return HapticService();
});

final blockingServiceProvider = Provider<BlockingService>((ref) {
  if (kIsWeb || (!Platform.isAndroid && !Platform.isIOS)) {
    return MockBlockingService();
  }
  return NativeBlockingService();
});

final focusSessionProvider =
    StateNotifierProvider<FocusSessionNotifier, FocusSession>((ref) {
      final blockingService = ref.watch(blockingServiceProvider);
      return FocusSessionNotifier(ref, blockingService);
    });

class FocusSessionNotifier extends StateNotifier<FocusSession> {
  final Ref _ref;
  final BlockingService _blockingService;
  Timer? _timer;

  int _totalFocusSeconds = 0;
  int _lastHapticTick = -1;

  SoundscapeService get _sound => _ref.read(soundscapeServiceProvider);
  FocusSound get _selectedSound => _ref.read(soundscapeProvider);
  HapticService get _haptic => _ref.read(hapticServiceProvider);

  FocusSessionNotifier(this._ref, this._blockingService)
    : super(const FocusSession(
        id: 'sess_initial',
        targetDurationSeconds: 1500,
        elapsedSeconds: 0,
        status: SessionStatus.idle,
        isStrictMode: true,
      )) {
    _restoreSession();
  }

  // ────────────── Restore ──────────────

  void _restoreSession() {
    final storage = _ref.read(storageServiceProvider);
    final saved = storage.getCurrentSession();
    if (saved == null) return;

    if (saved.status == SessionStatus.running && saved.startTime != null) {
      final elapsed = DateTime.now().difference(saved.startTime!).inSeconds;
      if (elapsed >= saved.targetDurationSeconds) {
        if (saved.pomodoroMode) {
          _handlePomodoroPhaseComplete();
        } else {
          state = saved.copyWith(
            status: SessionStatus.completed,
            elapsedSeconds: saved.targetDurationSeconds,
            xpEarned: (saved.targetDurationSeconds / 60).round() * 10,
            endTime: DateTime.now(),
          );
          storage.clearCurrentSession();
        }
        return;
      }
      state = saved.copyWith(elapsedSeconds: elapsed);
      if (saved.pomodoroMode) {
        _totalFocusSeconds = saved.pomodoroCycle * _pomodoroFocusDuration();
      }
      _startTimer();
    } else if (saved.status == SessionStatus.idle) {
      state = saved;
    }
  }

  // ────────────── Timer ──────────────

  void _startTimer() {
    _timer?.cancel();
    _lastHapticTick = -1;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final remaining = state.targetDurationSeconds - (state.elapsedSeconds + 1);
      if (state.elapsedSeconds + 1 >= state.targetDurationSeconds) {
        _timer?.cancel();
        if (state.pomodoroMode) {
          _handlePomodoroPhaseComplete();
        } else {
          _completeSession();
        }
      } else {
        state = state.copyWith(elapsedSeconds: state.elapsedSeconds + 1);
        _persistIfNeeded();
        if (remaining <= 10 && remaining > 0 && remaining != _lastHapticTick) {
          _lastHapticTick = remaining;
          _haptic.countdownTick();
        }
      }
    });
  }

  int _lastPersistTick = 0;
  void _persistIfNeeded() {
    if (state.elapsedSeconds - _lastPersistTick >= 15) {
      _lastPersistTick = state.elapsedSeconds;
      _ref.read(storageServiceProvider).saveCurrentSession(state);
    }
  }

  int _pomodoroFocusDuration() {
    return _ref.read(pomodoroConfigProvider).focusMinutes * 60;
  }

  // ────────────── Session Controls ──────────────

  void setDurationMinutes(int minutes) {
    if (state.status == SessionStatus.idle) {
      state = state.copyWith(targetDurationSeconds: minutes * 60);
    }
  }

  void toggleStrictMode(bool value) {
    if (state.status == SessionStatus.idle) {
      state = state.copyWith(isStrictMode: value);
    }
  }

  void togglePomodoroMode(bool value) {
    if (state.status == SessionStatus.idle) {
      state = state.copyWith(pomodoroMode: value);
    }
  }

  Future<void> startSession() async {
    if (state.status == SessionStatus.running) return;

    final blockedItems = _ref.read(blockListProvider);
    await _blockingService.startBlocking(
      itemsToBlock: blockedItems.where((i) => i.isEnabled).toList(),
      duration: Duration(seconds: state.targetDurationSeconds),
      isStrictMode: state.isStrictMode,
    );

    state = state.copyWith(
      status: SessionStatus.running,
      startTime: DateTime.now(),
      elapsedSeconds: 0,
      consistencyBreaks: 0,
    );

    _lastPersistTick = 0;
    await _ref.read(storageServiceProvider).saveCurrentSession(state);
    _startTimer();
    _haptic.sessionStart();
    if (_selectedSound != FocusSound.none) {
      await _sound.play(_selectedSound, volume: _ref.read(storageServiceProvider).getSoundVolume());
    }
  }

  Future<void> startPomodoroSession() async {
    if (state.status == SessionStatus.running) return;

    final config = _ref.read(pomodoroConfigProvider);
    final focusSec = config.focusMinutes * 60;

    final blockedItems = _ref.read(blockListProvider);
    await _blockingService.startBlocking(
      itemsToBlock: blockedItems.where((i) => i.isEnabled).toList(),
      duration: Duration(seconds: focusSec),
      isStrictMode: state.isStrictMode,
    );

    _totalFocusSeconds = 0;

    state = state.copyWith(
      status: SessionStatus.running,
      startTime: DateTime.now(),
      targetDurationSeconds: focusSec,
      elapsedSeconds: 0,
      consistencyBreaks: 0,
      pomodoroMode: true,
      pomodoroPhase: PomodoroPhase.focus,
      pomodoroCycle: 0,
      pomodoroBreakCycle: 0,
    );

    _lastPersistTick = 0;
    await _ref.read(storageServiceProvider).saveCurrentSession(state);
    _startTimer();
    _haptic.sessionStart();
    if (_selectedSound != FocusSound.none) {
      await _sound.play(_selectedSound, volume: _ref.read(storageServiceProvider).getSoundVolume());
    }
  }

  void reportConsistencyBreak() {
    if (state.status != SessionStatus.running) return;
    state = state.copyWith(consistencyBreaks: state.consistencyBreaks + 1);
    debugPrint('[FocusSession] Consistency break #${state.consistencyBreaks}');
  }

  // ────────────── End / Cancel ──────────────

  Future<void> endSessionOverride() async {
    _timer?.cancel();
    await _sound.stop();
    await _blockingService.stopBlocking();

    int durationMin = (state.elapsedSeconds / 60).round();
    if (durationMin < 1 && state.elapsedSeconds > 10) durationMin = 1;
    int earnedXp = durationMin * 10;

    state = state.copyWith(
      status: SessionStatus.cancelled,
      xpEarned: earnedXp,
      endTime: DateTime.now(),
    );
    await _ref.read(storageServiceProvider).clearCurrentSession();
  }

  Future<void> _completeSession() async {
    _timer?.cancel();
    await _sound.stop();
    await _blockingService.stopBlocking();
    _haptic.sessionComplete();


    int durationMin = (state.targetDurationSeconds / 60).round();
    int earnedXp = durationMin * 10;

    state = state.copyWith(
      status: SessionStatus.completed,
      elapsedSeconds: state.targetDurationSeconds,
      xpEarned: earnedXp,
      endTime: DateTime.now(),
    );
    await _ref.read(storageServiceProvider).clearCurrentSession();
  }

  // ────────────── Pomodoro Cycle ──────────────

  Future<void> _handlePomodoroPhaseComplete() async {
    final config = _ref.read(pomodoroConfigProvider);

    if (state.pomodoroPhase == PomodoroPhase.focus) {
      _totalFocusSeconds += state.targetDurationSeconds;
      final newCycle = state.pomodoroCycle + 1;
      _haptic.phaseSwitch();

      if (newCycle >= config.sessionsPerSet) {
        await _startBreak(config.longBreakMinutes, PomodoroPhase.longBreak, newCycle);
      } else {
        await _startBreak(config.shortBreakMinutes, PomodoroPhase.shortBreak, newCycle);
      }
    } else {
      final newBreakCycle = state.pomodoroBreakCycle + 1;
      _haptic.phaseSwitch();

      if (state.pomodoroPhase == PomodoroPhase.longBreak) {
        await _finishPomodoroSet();
      } else {
        await _startNextFocus(config, newBreakCycle);
      }
    }
  }

  Future<void> _startBreak(int breakMinutes, PomodoroPhase phase, int newCycle) async {
    await _sound.pause();
    await _blockingService.stopBlocking();

    final breakSec = breakMinutes * 60;

    state = state.copyWith(
      pomodoroPhase: phase,
      pomodoroCycle: newCycle,
      pomodoroBreakCycle: state.pomodoroBreakCycle,
      targetDurationSeconds: breakSec,
      elapsedSeconds: 0,
    );

    if (!state.isStrictMode) {
      _totalFocusSeconds += 0; // break doesn't count as focus
    }

    await _ref.read(storageServiceProvider).saveCurrentSession(state);

    if (config().autoStartBreaks) {
      _startTimer();
    }
  }

  PomodoroConfig config() => _ref.read(pomodoroConfigProvider);

  Future<void> _startNextFocus(PomodoroConfig config, int newBreakCycle) async {
    final focusSec = config.focusMinutes * 60;

    final blockedItems = _ref.read(blockListProvider);

    if (_selectedSound != FocusSound.none) {
      await _sound.resume();
    }
    await _blockingService.startBlocking(
      itemsToBlock: blockedItems.where((i) => i.isEnabled).toList(),
      duration: Duration(seconds: focusSec),
      isStrictMode: state.isStrictMode,
    );

    state = state.copyWith(
      pomodoroPhase: PomodoroPhase.focus,
      pomodoroBreakCycle: newBreakCycle,
      targetDurationSeconds: focusSec,
      elapsedSeconds: 0,
    );

    await _ref.read(storageServiceProvider).saveCurrentSession(state);
    if (config.autoStartFocus) {
      _startTimer();
    }
  }

  Future<void> skipBreak() async {
    if (!state.pomodoroMode || state.pomodoroPhase == PomodoroPhase.focus) return;
    _timer?.cancel();

    final config = _ref.read(pomodoroConfigProvider);
    await _startNextFocus(config, state.pomodoroBreakCycle);
  }

  Future<void> _finishPomodoroSet() async {
    _timer?.cancel();
    await _sound.stop();
    await _blockingService.stopBlocking();
    _haptic.sessionComplete();


    final totalFocusMin = (_totalFocusSeconds / 60).round();
    int earnedXp = totalFocusMin * 10;

    state = state.copyWith(
      status: SessionStatus.completed,
      elapsedSeconds: state.targetDurationSeconds,
      xpEarned: earnedXp,
      endTime: DateTime.now(),
    );
    await _ref.read(storageServiceProvider).clearCurrentSession();
  }

  // ────────────── Finish & Save ──────────────

  Future<void> finishAndResetSession({required bool saveLog}) async {
    _timer?.cancel();
    await _sound.stop();
    await _blockingService.stopBlocking();
    await _ref.read(storageServiceProvider).clearCurrentSession();

    if (saveLog && state.elapsedSeconds > 10) {
      int durationMin = (state.elapsedSeconds / 60).round();
      if (durationMin < 1) durationMin = 1;

      final totalFocusMin = state.pomodoroMode
          ? (_totalFocusSeconds / 60).round()
          : durationMin;

      final storage = _ref.read(storageServiceProvider);
      final now = DateTime.now();

      final log = FocusSessionLog(
        id: now.millisecondsSinceEpoch.toString(),
        timestamp: now,
        durationMinutes: totalFocusMin,
        isStrictMode: state.isStrictMode,
        xpEarned: state.xpEarned,
        isCompleted: true,
        isPomodoro: state.pomodoroMode,
        pomodoroSessions: state.pomodoroCycle,
      );
      await storage.addSessionLog(log);
      _ref.read(storageMutationProvider.notifier).state++;

      await _ref
          .read(userProfileProvider.notifier)
          .addSessionResult(
            xpEarned: state.xpEarned,
            focusMinutes: totalFocusMin,
            sessionTime: now,
            consistencyBreaks: state.consistencyBreaks,
            pomodoroSessions: state.pomodoroMode ? state.pomodoroCycle : 0,
          );
    }

    resetSession();
  }

  void resetSession() {
    _timer?.cancel();
    _totalFocusSeconds = 0;
    state = FocusSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      targetDurationSeconds: state.targetDurationSeconds > 0
          ? state.targetDurationSeconds
          : 1500,
      elapsedSeconds: 0,
      status: SessionStatus.idle,
      isStrictMode: state.isStrictMode,
      pomodoroMode: state.pomodoroMode,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
