import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/pin_dialog.dart';
import '../../../core/widgets/permission_request_screen.dart';
import '../../../core/services/blocking_service.dart';
import '../../profile/data/user_profile_provider.dart';
import '../data/focus_session_provider.dart';
import '../data/pomodoro_config_provider.dart';
import '../data/soundscape_provider.dart';
import '../domain/focus_session.dart';
import '../domain/focus_sound.dart';
import 'focus_summary_overlay.dart';
import 'countdown_displays.dart';

class FocusSessionScreen extends ConsumerStatefulWidget {
  const FocusSessionScreen({super.key});

  @override
  ConsumerState<FocusSessionScreen> createState() => _FocusSessionScreenState();
}

class _FocusSessionScreenState extends ConsumerState<FocusSessionScreen> {
  StreamSubscription<BlockedAppEvent>? _blockedAppSub;

  @override
  void dispose() {
    _blockedAppSub?.cancel();
    super.dispose();
  }




  void _listenToBlockedApps() {
    _blockedAppSub?.cancel();
    final blockingService = ref.read(blockingServiceProvider);
    _blockedAppSub = blockingService.onBlockedAppOpened.listen((event) async {
      if (!mounted) return;
      final profile = ref.read(userProfileProvider);
      final session = ref.read(focusSessionProvider);
      if (session.status != SessionStatus.running) return;

      bool pinApproved;
      if (profile.pin.isEmpty) {
        pinApproved = true;
      } else {
        pinApproved = await showDialog<bool>(
          context: context,
          useRootNavigator: true,
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: const Color(0xFF10281F),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Colors.white24),
            ),
            title: Row(
              children: [
                const Icon(AppIcons.shield, color: AppColors.warmAmber, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${event.appName} Diblokir',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Aplikasi ini sedang diblokir selama sesi fokus. Masukkan PIN untuk mengaksesnya — tapi ini akan mencatat pelanggaran konsistensi.',
                  style: TextStyle(color: Color(0xFFA8C6BD), fontSize: 13),
                ),
                const SizedBox(height: 8),
                Text(
                  '⚠️ ${ref.read(focusSessionProvider).consistencyBreaks + 1}x pelanggaran akan mereset streak & mengurangi XP',
                  style: const TextStyle(color: AppColors.error, fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                PinDialog(correctPin: profile.pin),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Tutup', style: TextStyle(color: Colors.white60)),
              ),
            ],
          ),
        ) ?? false;
      }

      if (pinApproved == true && mounted) {
        await blockingService.reportBypass(event.packageOrDomain);
        if (mounted) {
          ref.read(focusSessionProvider.notifier).reportConsistencyBreak();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Pelanggaran dicatat! +${ref.read(focusSessionProvider).consistencyBreaks}x',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
              backgroundColor: Theme.of(context).colorScheme.errorContainer,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
    });
  }

  String _styleDisplayName(CountdownStyle style) {
    switch (style) {
      case CountdownStyle.classic: return 'Classic';
      case CountdownStyle.flip: return 'Flip';
      case CountdownStyle.digital: return 'Digital';
      case CountdownStyle.minimal: return 'Minimal';
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SessionStatus>(focusSessionProvider.select((s) => s.status), (prev, next) {
      if (next == SessionStatus.running && prev != SessionStatus.running) {
        _listenToBlockedApps();
      } else if (next != SessionStatus.running && prev == SessionStatus.running) {
        _blockedAppSub?.cancel();
      }
    });

    final session = ref.watch(focusSessionProvider);
    final profile = ref.watch(userProfileProvider);
    final sessionNotifier = ref.read(focusSessionProvider.notifier);

    final isRunning = session.status == SessionStatus.running;
    final isFinished =
        session.status == SessionStatus.completed ||
        session.status == SessionStatus.cancelled;
    final isIdle = session.status == SessionStatus.idle;

    final remainingSecs =
        session.targetDurationSeconds - session.elapsedSeconds;
    final progressRatio = session.targetDurationSeconds > 0
        ? session.elapsedSeconds / session.targetDurationSeconds
        : 0.0;

    return PopScope(
      canPop: session.status != SessionStatus.running,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Akhiri sesi dulu sebelum kembali.',
              ),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.warmAmber,
              duration: const Duration(seconds: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.all(16),
            ),
          );
        }
      },
      child: Scaffold(
      backgroundColor: AppColors.forestGreen,
      appBar: AppBar(
        backgroundColor: AppColors.forestGreen,
        elevation: 0,
        leading: const Icon(AppIcons.shield, color: Colors.white, size: 24),
        title: const Text(
          'Ora Peduli Mode',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.warmAmber.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  session.isStrictMode ? AppIcons.lock : AppIcons.unlock,
                  color: AppColors.warmAmber,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  session.isStrictMode ? 'Strict' : 'Normal',
                  style: const TextStyle(
                    color: AppColors.warmAmber,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(top: 10, bottom: 110),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Mascot & Circular Timer Stack
              Stack(
                alignment: Alignment.center,
                children: [
                  // Mascot Sitting on top of Timer Ring
                  Positioned(
                    top: 0,
                    child: Image.asset(
                      'assets/illustrations/babydino-focus.png',
                      width: 120,
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ),
                  _CountdownDisplay(
                    remainingSecs: remainingSecs,
                    progressRatio: isRunning ? progressRatio : 0.0,
                    pomodoroPhase: session.pomodoroMode ? session.pomodoroPhase : null,
                    pomodoroMode: session.pomodoroMode,
                    phaseLabel: session.pomodoroMode ? _pomodoroPhaseLabel(session) : 'Focus Time',
                    countdownStyle: CountdownStyle.values.firstWhere(
                      (s) => s.name == profile.countdownStyle,
                      orElse: () => CountdownStyle.classic,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

            // Status Banner Title & Description
            Text(
              isRunning
                  ? (session.pomodoroMode
                        ? _pomodoroStatusTitle(session)
                        : 'Ora Peduli Mode Active')
                  : (session.status == SessionStatus.completed
                        ? 'Session Completed! \u{1F389}'
                        : 'Ready to Focus'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                isRunning
                    ? (session.pomodoroMode
                          ? _pomodoroStatusSubtitle(session)
                          : 'Distractions don\u2019t matter.\nThis session cannot be skipped.')
                    : 'Select your duration and engage strict mode to lock out distracting apps.',
                style: const TextStyle(
                  color: Color(0xFFA8C6BD),
                  fontSize: 14,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            // Active Pill Status
            if (isRunning)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                          ? Icons.free_breakfast_outlined
                          : AppIcons.shield,
                      color: session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                          ? const Color(0xFF7AB89D)
                          : AppColors.warmAmber,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                          ? 'On break'
                          : 'Blocking distractions',
                      style: TextStyle(
                        color: session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                            ? const Color(0xFF7AB89D)
                            : AppColors.warmAmber,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (ref.watch(soundscapeProvider) != FocusSound.none) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.music_note,
                              color: session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                                  ? const Color(0xFF7AB89D)
                                  : AppColors.warmAmber,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              ref.watch(soundscapeProvider).displayName,
                              style: TextStyle(
                                color: session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                                    ? const Color(0xFF7AB89D)
                                    : AppColors.warmAmber,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                ],
              ),
            ),
            // Skip Break button (pomodoro break phase)
            if (isRunning && session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: GestureDetector(
                  onTap: () => sessionNotifier.skipBreak(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.skip_next, color: AppColors.success, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Skip Break',
                          style: TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Debug: simulate blocked app detection (web/mock testing)
            if (isRunning && !session.pomodoroMode)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: GestureDetector(
                  onTap: () {
                    final svc = ref.read(blockingServiceProvider);
                    if (svc is MockBlockingService) {
                      svc.simulateBlockedApp('com.instagram.android', 'Instagram');
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.white38, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'Test: Buka Aplikasi Diblokir',
                          style: TextStyle(color: Colors.white38, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Idle Controls
            if (isIdle) ...[
              // Mode Selector
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => sessionNotifier.togglePomodoroMode(false),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: !session.pomodoroMode
                                ? AppColors.warmAmber
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Focus Session',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => sessionNotifier.togglePomodoroMode(true),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: session.pomodoroMode
                                ? AppColors.warmAmber
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Pomodoro',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Soundscape Selector
              Consumer(
                builder: (context, ref, child) {
                  final currentSound = ref.watch(soundscapeProvider);
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.music_note,
                            color: Colors.white.withValues(alpha: 0.6),
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Sound',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: FocusSound.values.map((sound) {
                          final isSelected = currentSound == sound;
                          return GestureDetector(
                            onTap: () {
                              ref
                                  .read(soundscapeProvider.notifier)
                                  .selectSound(sound);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.warmAmber
                                    : Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.warmAmber
                                      : Colors.white24,
                                  width: 1.2,
                                ),
                              ),
                              child: Text(
                                sound == FocusSound.none ? 'Off' : sound.displayName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  );
                },
              ),
              // Countdown Style Selector
              Consumer(
                builder: (context, ref, child) {
                  final profile = ref.watch(userProfileProvider);
                  final currentStyle = profile.countdownStyle;
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            AppIcons.clock,
                            color: Colors.white.withValues(alpha: 0.6),
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Timer Style',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: CountdownStyle.values.map((style) {
                          final isSelected = style.name == currentStyle;
                          return GestureDetector(
                            onTap: () {
                              ref
                                  .read(userProfileProvider.notifier)
                                  .setCountdownStyle(style.name);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.warmAmber
                                    : Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.warmAmber
                                      : Colors.white24,
                                  width: 1.2,
                                ),
                              ),
                              child: Text(
                                _styleDisplayName(style),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),

              if (!session.pomodoroMode) ...[
                // Standard mode: duration chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...[15, 25, 45, 60].map((mins) {
                        final isSelected =
                            session.targetDurationSeconds == mins * 60;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: GestureDetector(
                            onTap: () => sessionNotifier.setDurationMinutes(mins),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.warmAmber
                                    : Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.warmAmber
                                      : Colors.white30,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                '${mins}m',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      // Custom Duration Chip
                      Builder(
                        builder: (context) {
                          final currentMins = session.targetDurationSeconds ~/ 60;
                          final isCustomSelected = ![15, 25, 45, 60].contains(currentMins);
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: GestureDetector(
                              onTap: () => _showCustomDurationDialog(context, ref, currentMins),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isCustomSelected
                                      ? AppColors.warmAmber
                                      : Colors.white.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isCustomSelected
                                        ? AppColors.warmAmber
                                        : Colors.white30,
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      AppIcons.plus,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      isCustomSelected ? '${currentMins}m' : 'Custom',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Strict Mode (Ora Peduli)',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Switch(
                      value: session.isStrictMode,
                      activeTrackColor: AppColors.warmAmber,
                      onChanged: (val) => sessionNotifier.toggleStrictMode(val),
                    ),
                  ],
                ),
              ] else ...[
                // Pomodoro Config Panel
                _PomodoroConfigPanel(sessionNotifier: sessionNotifier),
              ],
            ],

            const SizedBox(height: 24),

            // Focus Summary Overlay (animated)
            if (session.status == SessionStatus.completed ||
                session.status == SessionStatus.cancelled) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: FocusSummaryOverlay(),
              ),
              const SizedBox(height: 16),
            ],

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: SizedBox(
                  width: double.infinity,
                  child: IgnorePointer(
                    ignoring: isFinished,
                    child: ElevatedButton.icon(
                  onPressed: () async {
                    if (isFinished) {
                      return;
                    }
                    if (isIdle) {
                      final svc = ref.read(blockingServiceProvider);
                      if (svc is NativeBlockingService &&
                          defaultTargetPlatform == TargetPlatform.android) {
                        final granted = await showPermissionRequestScreen(
                          context, svc,
                        );
                        if (!granted || !mounted) return;
                      }
                      if (session.pomodoroMode) {
                        sessionNotifier.startPomodoroSession();
                      } else {
                        sessionNotifier.startSession();
                      }
                    } else if (isRunning) {
                      if (session.isStrictMode) {
                        bool pinApproved;
                        if (profile.pin.isEmpty) {
                          pinApproved = true;
                        } else {
                          pinApproved = await showDialog<bool>(
                            context: context,
                            useRootNavigator: true,
                            builder: (context) =>
                                PinDialog(correctPin: profile.pin),
                          ) ?? false;
                        }
                        if (pinApproved) {
                          sessionNotifier.endSessionOverride();
                        }
                      } else {
                        sessionNotifier.endSessionOverride();
                      }
                    }
                  },
                  icon: Icon(
                    isIdle ? AppIcons.play : AppIcons.lock,
                    color: isRunning && session.isStrictMode
                        ? Colors.white38
                        : Colors.white,
                  ),
                  label: Text(
                    isFinished
                        ? 'Selesaikan Sesi Dulu ↑'
                        : (isIdle
                              ? (session.pomodoroMode ? 'Start Pomodoro' : 'Start Session')
                              : (session.pomodoroMode && session.pomodoroPhase != PomodoroPhase.focus
                                    ? 'Akhiri Istirahat'
                                    : 'End Session')),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            style: ElevatedButton.styleFrom(
                    backgroundColor: isRunning
                        ? (session.isStrictMode
                              ? AppColors.forestGreen
                              : AppColors.error)
                        : AppColors.warmAmber,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ),
          ),
          ),

            if (isRunning && session.isStrictMode) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(AppIcons.lock, color: Colors.white38, size: 12),
                  SizedBox(width: 4),
                  Text(
                    'Unavailable in Strict Mode (PIN required)',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    ),
    ),
    );
  }

  String _pomodoroStatusTitle(FocusSession s) {
    final total = ref.read(pomodoroConfigProvider).sessionsPerSet;
    switch (s.pomodoroPhase) {
      case PomodoroPhase.focus:
        return 'Focus ${s.pomodoroCycle + 1}/$total';
      case PomodoroPhase.shortBreak:
        return 'Short Break ${s.pomodoroBreakCycle + 1}';
      case PomodoroPhase.longBreak:
        return 'Long Break';
    }
  }

  String _pomodoroStatusSubtitle(FocusSession s) {
    switch (s.pomodoroPhase) {
      case PomodoroPhase.focus:
        return 'Stay focused until the break.';
      case PomodoroPhase.shortBreak:
        return 'Take a short rest.';
      case PomodoroPhase.longBreak:
        return 'Well done! Take a longer break.';
    }
  }

  String _pomodoroPhaseLabel(FocusSession s) {
    final total = ref.read(pomodoroConfigProvider).sessionsPerSet;
    switch (s.pomodoroPhase) {
      case PomodoroPhase.focus:
        return 'Focus ${s.pomodoroCycle + 1}/$total';
      case PomodoroPhase.shortBreak:
        return 'Short Break';
      case PomodoroPhase.longBreak:
        return 'Long Break';
    }
  }

  void _showCustomDurationDialog(
      BuildContext context, WidgetRef ref, int currentMinutes) {
    final controller = TextEditingController(text: currentMinutes.toString());
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF10281F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.white24),
          ),
          title: const Text(
            'Atur Menit Manual',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Masukkan durasi fokus yang Anda inginkan (1 - 720 menit):',
                style: TextStyle(color: Color(0xFFA8C6BD), fontSize: 13),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                autofocus: true,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  suffixText: 'menit',
                  suffixStyle: const TextStyle(
                    color: AppColors.warmAmber,
                    fontWeight: FontWeight.bold,
                  ),
                  filled: true,
                  fillColor: Colors.black.withValues(alpha: 0.3),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.white30),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.warmAmber,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  const Text('Batal', style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warmAmber,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final mins = int.tryParse(controller.text.trim());
                if (mins != null && mins > 0 && mins <= 720) {
                  ref
                      .read(focusSessionProvider.notifier)
                      .setDurationMinutes(mins);
                  Navigator.pop(context);
                }
              },
              child: const Text(
                'Simpan Durasi',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CountdownDisplay extends StatelessWidget {
  final int remainingSecs;
  final double progressRatio;
  final PomodoroPhase? pomodoroPhase;
  final bool pomodoroMode;
  final String phaseLabel;
  final CountdownStyle countdownStyle;

  const _CountdownDisplay({
    required this.remainingSecs,
    required this.progressRatio,
    this.pomodoroPhase,
    required this.pomodoroMode,
    required this.phaseLabel,
    required this.countdownStyle,
  });

  String _formatTime(int secs) {
    final m = (secs ~/ 60).toString().padLeft(2, '0');
    final s = (secs % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final minutes = remainingSecs ~/ 60;
    final seconds = remainingSecs % 60;
    final phaseColor = pomodoroPhase != null && pomodoroPhase != PomodoroPhase.focus
        ? AppColors.success
        : null;

    if (countdownStyle == CountdownStyle.classic) {
      return Container(
        margin: const EdgeInsets.only(top: 80),
        width: 240,
        height: 240,
        child: CustomPaint(
          painter: TimerRingPainter(
            progress: progressRatio,
            progressColor: phaseColor,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                Text(
                  phaseLabel,
                  style: TextStyle(
                    color: pomodoroPhase != null && pomodoroPhase != PomodoroPhase.focus
                        ? const Color(0xFF7AB89D)
                        : const Color(0xFFA8C6BD),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _formatTime(remainingSecs),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      pomodoroMode
                          ? (pomodoroPhase == PomodoroPhase.focus
                                ? AppIcons.leaf
                                : Icons.free_breakfast_outlined)
                          : AppIcons.leaf,
                      color: pomodoroPhase != null && pomodoroPhase != PomodoroPhase.focus
                          ? const Color(0xFF7AB89D)
                          : const Color(0xFFA8C6BD),
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      pomodoroMode
                          ? (pomodoroPhase == PomodoroPhase.focus ? 'Focusing' : 'Resting')
                          : 'Stay focused',
                      style: TextStyle(
                        color: pomodoroPhase != null && pomodoroPhase != PomodoroPhase.focus
                            ? const Color(0xFF7AB89D)
                            : const Color(0xFFA8C6BD),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Non-classic styles
    final minutesDigits = minutes.toString().padLeft(2, '0');
    final secondsDigits = seconds.toString().padLeft(2, '0');
    final isBreak = pomodoroPhase != null && pomodoroPhase != PomodoroPhase.focus;

    Widget timerWidget;
    switch (countdownStyle) {
      case CountdownStyle.flip:
        timerWidget = FlipClockTimer(minutes: minutes, seconds: seconds);
        break;
      case CountdownStyle.digital:
        timerWidget = DigitalTimer(minutes: minutes, seconds: seconds);
        break;
      case CountdownStyle.minimal:
        timerWidget = MinimalTimer(minutes: minutes, seconds: seconds);
        break;
      default:
        timerWidget = Text(
          '$minutesDigits:$secondsDigits',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 52,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          timerWidget,
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                pomodoroMode
                    ? (pomodoroPhase == PomodoroPhase.focus
                          ? AppIcons.leaf
                          : Icons.free_breakfast_outlined)
                    : AppIcons.leaf,
                color: isBreak ? const Color(0xFF7AB89D) : const Color(0xFFA8C6BD),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                pomodoroMode
                    ? (pomodoroPhase == PomodoroPhase.focus ? 'Focusing' : 'Resting')
                    : 'Stay focused',
                style: TextStyle(
                  color: isBreak ? const Color(0xFF7AB89D) : const Color(0xFFA8C6BD),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PomodoroConfigPanel extends ConsumerWidget {
  final FocusSessionNotifier sessionNotifier;

  const _PomodoroConfigPanel({required this.sessionNotifier});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(pomodoroConfigProvider);
    final notifier = ref.read(pomodoroConfigProvider.notifier);

    return Column(
      children: [
        _ConfigSlider(
          label: 'Focus Duration',
          value: config.focusMinutes.toDouble(),
          min: 10,
          max: 60,
          unit: 'min',
          onChanged: (v) => notifier.setFocusMinutes(v.round()),
        ),
        _ConfigSlider(
          label: 'Short Break',
          value: config.shortBreakMinutes.toDouble(),
          min: 1,
          max: 15,
          unit: 'min',
          onChanged: (v) => notifier.setShortBreakMinutes(v.round()),
        ),
        _ConfigSlider(
          label: 'Long Break',
          value: config.longBreakMinutes.toDouble(),
          min: 5,
          max: 30,
          unit: 'min',
          onChanged: (v) => notifier.setLongBreakMinutes(v.round()),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(AppIcons.leaf, color: Colors.white70, size: 16),
              const SizedBox(width: 8),
              const Text(
                'Sessions per set',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const Spacer(),
              _StepButton(
                label: '${config.sessionsPerSet}',
                onDecrement: config.sessionsPerSet > 2
                    ? () => notifier.setSessionsPerSet(config.sessionsPerSet - 1)
                    : null,
                onIncrement: config.sessionsPerSet < 10
                    ? () => notifier.setSessionsPerSet(config.sessionsPerSet + 1)
                    : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _ToggleTile(
                label: 'Auto-start breaks',
                value: config.autoStartBreaks,
                onChanged: (_) => notifier.toggleAutoStartBreaks(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ToggleTile(
                label: 'Auto-start focus',
                value: config.autoStartFocus,
                onChanged: (_) => notifier.toggleAutoStartFocus(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ConfigSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final String unit;
  final ValueChanged<double> onChanged;

  const _ConfigSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  '${value.round()} $unit',
                  style: const TextStyle(
                    color: AppColors.warmAmber,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.warmAmber,
                inactiveTrackColor: Colors.white24,
                thumbColor: AppColors.warmAmber,
                overlayColor: AppColors.warmAmber.withValues(alpha: 0.12),
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              ),
              child: Slider(
                value: value,
                min: min,
                max: max,
                divisions: (max - min).round(),
                onChanged: onChanged,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  final String label;
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;

  const _StepButton({
    required this.label,
    this.onDecrement,
    this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onDecrement,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.remove, color: Colors.white, size: 16),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        GestureDetector(
          onTap: onIncrement,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 16),
          ),
        ),
      ],
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          SizedBox(
            height: 28,
            child: Switch.adaptive(
              value: value,
              activeTrackColor: AppColors.warmAmber,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class TimerRingPainter extends CustomPainter {
  final double progress;
  final Color? progressColor;

  TimerRingPainter({required this.progress, this.progressColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 20) / 2;

    final bgPaint = Paint()
      ..color = const Color(0xFF184D3E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final ringColor = progressColor ?? AppColors.warmAmber;

    final progressPaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, bgPaint);

    final startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        progressPaint,
      );

      final endAngle = startAngle + sweepAngle;
      final dotX = center.dx + radius * math.cos(endAngle);
      final dotY = center.dy + radius * math.sin(endAngle);

      canvas.drawCircle(Offset(dotX, dotY), 7, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant TimerRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.progressColor != progressColor;
  }
}
