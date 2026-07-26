import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/pin_dialog.dart';
import '../../profile/data/user_profile_provider.dart';
import '../data/focus_session_provider.dart';
import '../domain/focus_session.dart';

class FocusSessionScreen extends ConsumerWidget {
  const FocusSessionScreen({super.key});

  String _formatTime(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(focusSessionProvider);
    final profile = ref.watch(userProfileProvider);
    final sessionNotifier = ref.read(focusSessionProvider.notifier);

    final isRunning = session.status == SessionStatus.running;
    final isIdle =
        session.status == SessionStatus.idle ||
        session.status == SessionStatus.completed ||
        session.status == SessionStatus.cancelled;

    final remainingSecs =
        session.targetDurationSeconds - session.elapsedSeconds;
    final progressRatio = session.targetDurationSeconds > 0
        ? session.elapsedSeconds / session.targetDurationSeconds
        : 0.0;

    return Scaffold(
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
          padding: const EdgeInsets.only(top: 10, bottom: 90),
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
                  Container(
                    margin: const EdgeInsets.only(top: 80),
                    width: 240,
                    height: 240,
                    child: CustomPaint(
                      painter: TimerRingPainter(
                        progress: isRunning ? progressRatio : 0.0,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 30),
                            const Text(
                              'Focus Time',
                              style: TextStyle(
                                color: Color(0xFFA8C6BD),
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
                              children: const [
                                Icon(
                                  AppIcons.leaf,
                                  color: Color(0xFFA8C6BD),
                                  size: 14,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Stay focused',
                                  style: TextStyle(
                                    color: Color(0xFFA8C6BD),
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
                  ),
                ],
              ),

              const SizedBox(height: 20),

            // Status Banner Title & Description
            Text(
              isRunning
                  ? 'Ora Peduli Mode Active'
                  : (session.status == SessionStatus.completed
                        ? 'Session Completed! 🎉'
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
                    ? 'Distractions don’t matter.\nThis session cannot be skipped.'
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
                  children: const [
                    Icon(
                      AppIcons.shield,
                      color: AppColors.warmAmber,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Blocking distractions',
                      style: TextStyle(
                        color: AppColors.warmAmber,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            // Idle Duration Preset Chips
            if (isIdle) ...[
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
            ],

            const SizedBox(height: 24),

            // End Session Result Card (Simpan atau Buang)
            if (session.status == SessionStatus.completed ||
                session.status == SessionStatus.cancelled) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.warmAmber.withValues(alpha: 0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            session.status == SessionStatus.completed
                                ? AppIcons.award
                                : AppIcons.clock,
                            color: AppColors.warmAmber,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            session.status == SessionStatus.completed
                                ? 'Sesi Selesai! 🎉'
                                : 'Sesi Dihentikan',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Waktu fokus: ${session.elapsedSeconds ~/ 60}m ${session.elapsedSeconds % 60}s  •  XP: +${session.xpEarned} XP',
                        style: const TextStyle(
                          color: Color(0xFFA8C6BD),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white70,
                                side: const BorderSide(color: Colors.white30),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              onPressed: () => sessionNotifier.finishAndResetSession(
                                saveLog: false,
                              ),
                              child: const Text('Buang Sesi'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.warmAmber,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              onPressed: () => sessionNotifier.finishAndResetSession(
                                saveLog: true,
                              ),
                              child: const Text(
                                'Simpan & Reset',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Action Button (Start / End Session)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if (isIdle) {
                      sessionNotifier.startSession();
                    } else if (isRunning) {
                      if (session.isStrictMode) {
                        // Show PIN Gate
                        final bool? pinApproved = await showDialog<bool>(
                          context: context,
                          useRootNavigator: true,
                          builder: (context) =>
                              PinDialog(correctPin: profile.pin),
                        );
                        if (pinApproved == true) {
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
                    isIdle ? 'Start Session' : 'End Session',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isRunning
                        ? (session.isStrictMode
                              ? const Color(0xFF1B4E3E)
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
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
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

class TimerRingPainter extends CustomPainter {
  final double progress;

  TimerRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 20) / 2;

    final bgPaint = Paint()
      ..color = const Color(0xFF184D3E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final progressPaint = Paint()
      ..color = AppColors.warmAmber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = AppColors.warmAmber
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
    return oldDelegate.progress != progress;
  }
}
