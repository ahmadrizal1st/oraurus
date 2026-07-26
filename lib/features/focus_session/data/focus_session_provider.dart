import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/focus_session.dart';
import '../../stats/domain/focus_session_log.dart';
import '../../../core/services/blocking_service.dart';
import '../../profile/data/user_profile_provider.dart';
import '../../blocklist/data/blocklist_provider.dart';

final blockingServiceProvider = Provider<BlockingService>((ref) {
  return MockBlockingService();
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

  FocusSessionNotifier(this._ref, this._blockingService)
    : super(
        const FocusSession(
          id: 'sess_initial',
          targetDurationSeconds: 1500, // 25 min Pomodoro default
          elapsedSeconds: 0,
          status: SessionStatus.idle,
          isStrictMode: true,
        ),
      );

  void setDurationMinutes(int minutes) {
    if (state.status != SessionStatus.running) {
      state = state.copyWith(
        targetDurationSeconds: minutes * 60,
        elapsedSeconds: 0,
        status: SessionStatus.idle,
      );
    }
  }

  void toggleStrictMode(bool value) {
    if (state.status != SessionStatus.running) {
      state = state.copyWith(
        isStrictMode: value,
        status: SessionStatus.idle,
      );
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
    );

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.elapsedSeconds + 1 >= state.targetDurationSeconds) {
        _completeSession();
      } else {
        state = state.copyWith(elapsedSeconds: state.elapsedSeconds + 1);
      }
    });
  }

  void pauseSession() {
    if (state.status == SessionStatus.running && !state.isStrictMode) {
      _timer?.cancel();
      state = state.copyWith(status: SessionStatus.paused);
    }
  }

  Future<void> endSessionOverride() async {
    _timer?.cancel();
    await _blockingService.stopBlocking();

    int durationMin = (state.elapsedSeconds / 60).round();
    if (durationMin < 1 && state.elapsedSeconds > 10) durationMin = 1;
    int earnedXp = durationMin * 10;

    state = state.copyWith(
      status: SessionStatus.cancelled,
      xpEarned: earnedXp,
      endTime: DateTime.now(),
    );
  }

  Future<void> _completeSession() async {
    _timer?.cancel();
    await _blockingService.stopBlocking();

    int durationMin = (state.targetDurationSeconds / 60).round();
    int earnedXp = durationMin * 10;

    state = state.copyWith(
      status: SessionStatus.completed,
      elapsedSeconds: state.targetDurationSeconds,
      xpEarned: earnedXp,
      endTime: DateTime.now(),
    );
  }

  Future<void> finishAndResetSession({required bool saveLog}) async {
    _timer?.cancel();
    await _blockingService.stopBlocking();

    if (saveLog && state.elapsedSeconds > 10) {
      int durationMin = (state.elapsedSeconds / 60).round();
      if (durationMin < 1) durationMin = 1;
      int earnedXp = durationMin * 10;

      final storage = _ref.read(storageServiceProvider);
      final now = DateTime.now();

      final log = FocusSessionLog(
        id: now.millisecondsSinceEpoch.toString(),
        timestamp: now,
        durationMinutes: durationMin,
        isStrictMode: state.isStrictMode,
        xpEarned: earnedXp,
        isCompleted: state.status == SessionStatus.completed,
      );
      await storage.addSessionLog(log);

      await _ref.read(userProfileProvider.notifier).addSessionResult(
        xpEarned: earnedXp,
        focusMinutes: durationMin,
        sessionTime: now,
      );
    }

    resetSession();
  }

  void resetSession() {
    _timer?.cancel();
    state = FocusSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      targetDurationSeconds: state.targetDurationSeconds > 0 ? state.targetDurationSeconds : 1500,
      elapsedSeconds: 0,
      status: SessionStatus.idle,
      isStrictMode: state.isStrictMode,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
