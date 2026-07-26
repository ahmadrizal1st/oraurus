import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/oraurus_mascot.dart';
import '../../profile/data/user_profile_provider.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../data/stats_provider.dart';
import '../domain/session_stats.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  String _getBadgeAssetPath(String id) {
    switch (id) {
      case '1':
        return 'assets/illustrations/badges/first-focus.png';
      case '2':
        return 'assets/illustrations/badges/consistency-king.png';
      case '3':
        return 'assets/illustrations/badges/unstoppable.png';
      case '4':
        return 'assets/illustrations/badges/rex-pro.png';
      case '5':
        return 'assets/illustrations/badges/focus-master.png';
      case '6':
        return 'assets/illustrations/badges/pomodoro-master.png';
      case '7':
        return 'assets/illustrations/badges/goal-crusher.png';
      default:
        return 'assets/illustrations/badges/first-focus.png';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    final stats = ref.watch(statsProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Image.asset('assets/text.png', height: 40),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
          bottom: 90,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Header Title
            Row(
              children: const [
                Text(
                  'Your Progress',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 6),
                Text('✨', style: TextStyle(fontSize: 22)),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Keep focusing, keep evolving!',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // Card 1: Fosil XP & Dino Evolution Milestone
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/illustrations/fosil-xp.png',
                              width: 24,
                              height: 24,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Fosil XP',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              'Lv. ${profile.currentLevel} ${profile.stageName}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${profile.currentXp} / 3,000 XP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Linear XP Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: profile.currentXp / 3000,
                        minHeight: 12,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.warmAmber,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Evolution Milestones Timeline
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildMilestoneStage(context, 'Lv. 1', 'Dino Egg', DinoStage.egg,
                              profile.currentLevel == 1),
                          _buildArrow(),
                          _buildMilestoneStage(context, 'Lv. 2', 'Hatchling', DinoStage.hatchling,
                              profile.currentLevel >= 2 && profile.currentLevel < 7),
                          _buildArrow(),
                          _buildMilestoneStage(context, 'Lv. 7', 'Baby Rex', DinoStage.babyRex,
                              profile.currentLevel >= 7 && profile.currentLevel < 12),
                          _buildArrow(),
                          _buildMilestoneStage(context, 'Lv. 12', 'Teen Rex', DinoStage.teenRex,
                              profile.currentLevel >= 12 && profile.currentLevel < 20),
                          _buildArrow(),
                          _buildMilestoneStage(context, 'Lv. 20', 'Alpha Rex', DinoStage.alphaRex,
                              profile.currentLevel >= 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 2: Focus Time This Week Bar Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Focus Time This Week',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Total: ${_formatDuration(stats.weeklyTotalMinutes)}', // dari statsProvider (real)
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: () {
                        final maxMinutes = stats.weeklyBreakdown.fold<int>(
                          1,
                          (max, d) => d.focusMinutes > max ? d.focusMinutes : max,
                        );
                        final baseline = maxMinutes > 1 ? maxMinutes : 60;
                        return stats.weeklyBreakdown.map((day) {
                          final hasData = day.focusMinutes > 0;
                          final ratio = hasData ? day.focusMinutes / baseline : 0.0;
                          final barAlpha = hasData
                              ? (0.35 + (day.focusMinutes / baseline) * 0.65)
                              : 0.0;
                          return _buildBar(
                            context,
                            day.dayName,
                            hasData ? _formatDuration(day.focusMinutes) : '',
                            ratio,
                            barAlpha: barAlpha,
                            isPlaceholder: !hasData,
                          );
                        }).toList();
                      }(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 3: Your Streak Calendar Grid
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Your Streak',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              AppIcons.flame,
                              color: AppColors.warmAmber,
                              size: 22,
                            ),
                            Text(
                              '${profile.currentStreak} days',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.warmAmber,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Longest: ${profile.longestStreak} days',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    if (stats.consistencyBreaks > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.warning_amber_rounded, color: AppColors.error, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              '${stats.consistencyBreaks}x pelanggaran konsistensi',
                              style: const TextStyle(
                                color: AppColors.error,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),

                    Builder(
                      builder: (context) {
                        final logs = ref.watch(storageServiceProvider).getSessionLogs();
                        final today = DateTime.now();
                        final startDate = today.subtract(const Duration(days: 20));

                        int getFocusMinutesOn(DateTime date) {
                          return logs
                              .where(
                                (l) =>
                                    l.isCompleted &&
                                    l.timestamp.year == date.year &&
                                    l.timestamp.month == date.month &&
                                    l.timestamp.day == date.day,
                              )
                              .fold(0, (sum, l) => sum + l.durationMinutes);
                        }

                        String trackAsset(int minutes) {
                          if (minutes >= 60) return 'assets/illustrations/track-lg.png';
                          if (minutes >= 25) return 'assets/illustrations/track-md.png';
                          return 'assets/illustrations/track-sm.png';
                        }

                        return Column(
                          children: List.generate(3, (rowIndex) {
                            return Padding(
                              padding: EdgeInsets.only(
                                top: rowIndex > 0 ? 4 : 0,
                              ),
                              child: Row(
                                children: List.generate(7, (colIndex) {
                                  final index = rowIndex * 7 + colIndex;
                                  final date = startDate.add(Duration(days: index));
                                  final isFuture = date.isAfter(today);
                                  final isToday =
                                      date.year == today.year &&
                                      date.month == today.month &&
                                      date.day == today.day;
                                  final hasSession = !isFuture && getFocusMinutesOn(date) > 0;

                                  return Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 3),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 14),
                                        decoration: BoxDecoration(
                                          color: isFuture
                                              ? Colors.transparent
                                              : (isToday
                                                    ? Theme.of(context)
                                                          .colorScheme
                                                          .primaryContainer
                                                          .withValues(alpha: 0.8)
                                                    : Theme.of(context).colorScheme.primaryContainer),
                                          borderRadius: BorderRadius.circular(12),
                                          border: isFuture
                                              ? Border.all(
                                                  color: Theme.of(context).dividerColor,
                                                  style: BorderStyle.solid,
                                                )
                                              : (isToday
                                                    ? Border.all(color: AppColors.warmAmber, width: 2)
                                                    : null),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${date.day}',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.textMuted,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            if (isToday && !hasSession)
                                              Image.asset(
                                                'assets/illustrations/streak-egg.png',
                                                width: 28,
                                                height: 28,
                                              )
                                            else if (hasSession)
                                              Image.asset(
                                                trackAsset(getFocusMinutesOn(date)),
                                                width: 28,
                                                height: 28,
                                              )
                                            else
                                              const SizedBox(height: 28),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 4: Daily Goal
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daily Goal',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Set your daily focus target',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textMuted.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${stats.todayFocusMinutes} / ${stats.dailyGoalMinutes} min today',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${(stats.todayFocusMinutes / stats.dailyGoalMinutes * 100).clamp(0, 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: stats.dailyGoalAchieved
                                ? AppColors.forestGreen
                                : AppColors.warmAmber,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (stats.todayFocusMinutes / stats.dailyGoalMinutes)
                            .clamp(0.0, 1.0),
                        minHeight: 10,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHigh,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          stats.dailyGoalAchieved
                              ? AppColors.forestGreen
                              : AppColors.warmAmber,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Set Target',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [15, 30, 45, 60, 90, 120].map((min) {
                        final isSelected = profile.dailyGoalMinutes == min;
                        return ChoiceChip(
                          label: Text('${min}min'),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              ref
                                  .read(userProfileProvider.notifier)
                                  .setDailyGoal(min);
                            }
                          },
                          selectedColor: AppColors.warmAmber,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : null,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList(),
                    ),
                    if (profile.dailyGoalDays > 0) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            AppIcons.award,
                            size: 16,
                            color: AppColors.warmAmber,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Goal achieved ${profile.dailyGoalDays} day${profile.dailyGoalDays == 1 ? '' : 's'}!',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.warmAmber,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 5: Badges
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Badges',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.warmAmber.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${stats.badges.where((b) => b.isUnlocked).length}/${stats.badges.length}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.warmAmber,
                                ),
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () => _showAllBadgesModal(context, stats.badges),
                          child: const Row(
                            children: [
                              Text(
                                'View All',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.warmAmber,
                                ),
                              ),
                              Icon(
                                AppIcons.chevronRight,
                                color: AppColors.warmAmber,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Builder(
                      builder: (context) {
                        final unlocked =
                            stats.badges.where((b) => b.isUnlocked).toList();
                        if (unlocked.isEmpty) {
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/illustrations/badges/first-focus.png',
                                  width: 48,
                                  height: 48,
                                  color: AppColors.textMuted.withValues(alpha: 0.3),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'No badges yet. Keep focusing!',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textMuted.withValues(alpha: 0.6),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: unlocked.map((badge) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: _BadgePreviewCard(
                                  badge: badge,
                                  assetPath: _getBadgeAssetPath(badge.id),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showAllBadgesModal(BuildContext context, List<AchievementBadge> badges) {
    final unlockedCount = badges.where((b) => b.isUnlocked).length;
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.85,
          expand: false,
          builder: (ctx, scrollController) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.textMuted.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'All Badges',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warmAmber.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$unlockedCount/${badges.length} unlocked',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.warmAmber,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Complete challenges to unlock badges and evolve your Dino!',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: badges.length,
                      itemBuilder: (ctx, index) {
                        final badge = badges[index];
                        return _BadgeDetailCard(badge: badge, assetPath: _getBadgeAssetPath(badge.id));
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String _formatDuration(int totalMinutes) {
    final h = totalMinutes ~/ 60;
    final m = totalMinutes % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m.toString().padLeft(2, '0')}m';
  }

  Widget _buildMilestoneStage(
  BuildContext context,
  String level,
  String label,
  DinoStage stage,
  bool isActive,
) {
  final containerColor = isActive
      ? Theme.of(context).colorScheme.primaryContainer
      : Colors.transparent;
  final containerBorder = isActive
      ? Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6), width: 1.5)
      : Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.2));
  final labelColor = isActive
      ? Theme.of(context).colorScheme.onPrimaryContainer
      : null;
  final subLabelColor = isActive
      ? Theme.of(context).colorScheme.onPrimaryContainer.withValues(alpha: 0.7)
      : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: containerColor,
      borderRadius: BorderRadius.circular(16),
      border: containerBorder,
    ),
    child: Column(
      children: [
        OraurusMascot(stage: stage, size: 45, isSleeping: false),
        const SizedBox(height: 6),
        Text(
          level,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: labelColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: subLabelColor),
        ),
      ],
    ),
  );
}

  Widget _buildArrow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Icon(AppIcons.chevronRight, color: AppColors.warmAmber, size: 20),
    );
  }

  Widget _buildBar(
    BuildContext context,
    String day,
    String timeText,
    double heightFactor, {
    double barAlpha = 1.0,
    bool isPlaceholder = false,
  }) {
    final borderColor = Theme.of(context).dividerColor.withValues(alpha: isPlaceholder ? 0.5 : 0.5);
    final borderWidth = isPlaceholder ? 1.0 : 1.5;
    return Column(
      children: [
        Text(
          timeText,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Container(
          width: 32,
          height: 110,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: borderColor,
              width: borderWidth,
              style: BorderStyle.solid,
            ),
          ),
          child: Container(
            width: 32,
            height: isPlaceholder ? 110 : (110 * heightFactor),
            decoration: BoxDecoration(
              color: isPlaceholder
                  ? Colors.transparent
                  : Theme.of(context).brightness == Brightness.dark
                      ? AppColors.warmAmber.withValues(alpha: barAlpha)
                      : AppColors.forestGreen.withValues(alpha: barAlpha),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _BadgePreviewCard extends StatelessWidget {
  final AchievementBadge badge;
  final String assetPath;

  const _BadgePreviewCard({
    required this.badge,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Theme.of(context).disabledColor,
                BlendMode.saturation,
              ),
              child: Image.asset(
                assetPath,
                width: 48,
                height: 48,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    AppIcons.award,
                    color: Theme.of(context).colorScheme.primary,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            badge.title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            badge.description,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _BadgeDetailCard extends StatelessWidget {
  final AchievementBadge badge;
  final String assetPath;

  const _BadgeDetailCard({
    required this.badge,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    final isUnlocked = badge.isUnlocked;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isUnlocked
            ? (isDark
                  ? AppColors.forestGreen.withValues(alpha: 0.2)
                  : AppColors.sageGreen.withValues(alpha: 0.35))
            : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isUnlocked
              ? AppColors.forestGreen.withValues(alpha: 0.4)
              : Theme.of(context).dividerColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: isUnlocked ? 1.0 : 0.35,
                child: Image.asset(
                  assetPath,
                  width: 52,
                  height: 52,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      AppIcons.award,
                      color: isUnlocked
                          ? AppColors.forestGreen
                          : AppColors.textMuted,
                      size: 28,
                    ),
                  ),
                ),
              ),
              if (!isUnlocked)
                Icon(
                  Icons.lock,
                  size: 20,
                  color: AppColors.textMuted.withValues(alpha: 0.7),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            badge.title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isUnlocked ? null : AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: isUnlocked
                  ? AppColors.forestGreen.withValues(alpha: 0.15)
                  : AppColors.textMuted.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isUnlocked ? 'Unlocked' : 'Locked',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isUnlocked
                    ? AppColors.forestGreen
                    : AppColors.textMuted,
              ),
            ),
          ),
          if (!isUnlocked && badge.targetProgress > 1) ...[
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: badge.currentProgress / badge.targetProgress,
                minHeight: 4,
                backgroundColor: AppColors.textMuted.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.warmAmber.withValues(alpha: 0.6),
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${badge.currentProgress}/${badge.targetProgress} ${badge.progressUnit}',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.textMuted.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
