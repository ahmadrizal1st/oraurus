import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/widgets/celebration_overlay.dart';
import '../../profile/data/user_profile_provider.dart';
import '../../profile/domain/user_profile.dart';
import '../../stats/data/stats_provider.dart';
import '../domain/focus_session.dart';
import '../data/focus_session_provider.dart';

class FocusSummaryOverlay extends ConsumerStatefulWidget {
  const FocusSummaryOverlay({super.key});

  @override
  ConsumerState<FocusSummaryOverlay> createState() => _FocusSummaryOverlayState();
}

class _FocusSummaryOverlayState extends ConsumerState<FocusSummaryOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;
  late Animation<double> _contentScale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _contentScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(focusSessionProvider);
    if (session.status != SessionStatus.completed &&
        session.status != SessionStatus.cancelled) {
      return const SizedBox.shrink();
    }

    final focusMin = (session.elapsedSeconds / 60).round().clamp(0, 999);
    final xpEarned = session.xpEarned;
    final profile = ref.watch(userProfileProvider);

    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: _slideUp,
        child: ScaleTransition(
          scale: _contentScale,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: session.status == SessionStatus.completed
                    ? AppColors.warmAmber.withValues(alpha: 0.5)
                    : Colors.white24,
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: session.status == SessionStatus.completed
                        ? AppColors.warmAmber.withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.1),
                  ),
                  child: Icon(
                    session.status == SessionStatus.completed
                        ? AppIcons.award
                        : AppIcons.clock,
                    color: session.status == SessionStatus.completed
                        ? AppColors.warmAmber
                        : Colors.white70,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  session.status == SessionStatus.completed
                      ? 'Sesi Selesai!'
                      : 'Sesi Dihentikan',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                _SummaryRow(
                  icon: AppIcons.clock,
                  label: 'Waktu Fokus',
                  value: '${focusMin ~/ 60}h ${focusMin % 60}m',
                ),
                const SizedBox(height: 12),
                _SummaryRow(
                  icon: AppIcons.award,
                  label: 'XP Diperoleh',
                  value: '+$xpEarned XP',
                ),
                const SizedBox(height: 12),
                _SummaryRow(
                  icon: AppIcons.flame,
                  label: 'Current Streak',
                  value: '${profile.currentStreak} days',
                ),
                if (session.consistencyBreaks > 0) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.error.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          color: AppColors.error,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${session.consistencyBreaks}x pelanggaran konsistensi',
                          style: const TextStyle(
                            color: AppColors.error,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (session.elapsedSeconds <= 10) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Sesi terlalu singkat, tidak akan tercatat di statistik.',
                    style: TextStyle(
                      color: AppColors.error.withValues(alpha: 0.8),
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: 20),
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
                        onPressed: () {
                          ref
                              .read(focusSessionProvider.notifier)
                              .finishAndResetSession(saveLog: false);
                        },
                        child: const Text('Buang'),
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
                        onPressed: () async {
                          final oldProfile = ref.read(userProfileProvider);
                          final oldBadges = _getUnlockedBadgesFromStats();
                          await ref
                              .read(focusSessionProvider.notifier)
                              .finishAndResetSession(saveLog: true);
                          if (!mounted) return;
                          _checkCelebrations(oldProfile, oldBadges);
                        },
                        child: const Text(
                          'Simpan & Lanjut',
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
      ),
    );
  }

  Set<String> _getUnlockedBadgesFromStats() {
    final stats = ref.read(statsProvider);
    return stats.badges.where((b) => b.isUnlocked).map((b) => b.id).toSet();
  }

  void _checkCelebrations(UserProfile oldProfile, Set<String> oldBadgeIds) {
    final newBadgeIds = _getUnlockedBadgesFromStats();
    final newBadges = newBadgeIds.difference(oldBadgeIds);
    if (newBadges.isNotEmpty) {
      final id = newBadges.first;
      final stats = ref.read(statsProvider);
      final badge = stats.badges.firstWhere(
        (b) => b.id == id,
        orElse: () => stats.badges.first,
      );
      showCelebration(
        context,
        CelebrationData(
          type: CelebrationType.badgeUnlock,
          title: 'Badge Unlocked!',
          subtitle: '${badge.title} — ${badge.description}',
          imageAsset: 'assets/illustrations/badges/focus-master.png',
        ),
      );
    }
  }
}

class _SummaryRow extends StatelessWidget {
  final dynamic icon;
  final String label;
  final String value;

  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.warmAmber, size: 20),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFA8C6BD),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
