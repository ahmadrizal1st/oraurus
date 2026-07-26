import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/oraurus_mascot.dart';
import '../../profile/data/user_profile_provider.dart';
import '../data/stats_provider.dart';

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
        title: Image.asset('assets/logo.png', height: 40),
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
                                color: Theme.of(context).colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${profile.currentXp} / 3,000 XP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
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
                        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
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
                          _buildMilestoneStage(
                            'Lv. 1',
                            'Dino Egg',
                            DinoStage.egg,
                            false,
                          ),
                          _buildArrow(),
                          _buildMilestoneStage(
                            'Lv. 2',
                            'Hatchling',
                            DinoStage.hatchling,
                            false,
                          ),
                          _buildArrow(),
                          _buildMilestoneStage(
                            'Lv. 7',
                            'Baby Rex',
                            DinoStage.babyRex,
                            true,
                          ),
                          _buildArrow(),
                          _buildMilestoneStage(
                            'Lv. 12',
                            'Teen Rex',
                            DinoStage.teenRex,
                            false,
                          ),
                          _buildArrow(),
                          _buildMilestoneStage(
                            'Lv. 20',
                            'Alpha Rex',
                            DinoStage.alphaRex,
                            false,
                          ),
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
                      children: const [
                        Text(
                          'Focus Time This Week',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Total: 14h 35m',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Custom Weekly Bar Chart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar('Mon', '1h 20m', 0.4),
                        _buildBar('Tue', '2h 35m', 0.8),
                        _buildBar('Wed', '3h 10m', 1.0),
                        _buildBar('Thu', '2h 00m', 0.65),
                        _buildBar('Fri', '2h 45m', 0.85),
                        _buildBar('Sat', '1h 05m', 0.35),
                        _buildBar('Sun', '', 0.0, isPlaceholder: true),
                      ],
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
                    const SizedBox(height: 16),

                    // 14 Day Grid Matrix
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 14,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.9,
                          ),
                      itemBuilder: (context, index) {
                        final dateNum = 22 + index;
                        final isEgg = (index == 6);
                        final isFuture = (index >= 12);

                        return Container(
                          decoration: BoxDecoration(
                            color: isFuture
                                ? Colors.transparent
                                : (isEgg
                                      ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8)
                                      : Theme.of(context).colorScheme.primaryContainer),
                            borderRadius: BorderRadius.circular(12),
                            border: isFuture
                                ? Border.all(
                                    color: Theme.of(context).dividerColor,
                                    style: BorderStyle.solid,
                                  )
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${dateNum > 30 ? dateNum - 30 : dateNum}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 2),
                              if (isEgg)
                                Image.asset(
                                  'assets/illustrations/streak-egg.png',
                                  width: 20,
                                  height: 20,
                                )
                              else if (!isFuture)
                                Image.asset(
                                  index % 3 == 0
                                      ? 'assets/illustrations/track-sm.png'
                                      : (index % 3 == 1
                                            ? 'assets/illustrations/track-md.png'
                                            : 'assets/illustrations/track-lg.png'),
                                  width: 20,
                                  height: 20,
                                )
                              else
                                const SizedBox(height: 20),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 4: Badges Grid
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Badges',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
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
                      ],
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: stats.badges.map((badge) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: Container(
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
                                  Image.asset(
                                    _getBadgeAssetPath(badge.id),
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).colorScheme.primaryContainer,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                AppIcons.award,
                                                color: Theme.of(
                                                  context,
                                                ).colorScheme.primary,
                                                size: 24,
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
                            ),
                          );
                        }).toList(),
                      ),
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

  Widget _buildMilestoneStage(
    String level,
    String label,
    DinoStage stage,
    bool isActive,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? AppColors.sageGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isActive
            ? Border.all(color: AppColors.forestGreen, width: 1.5)
            : null,
      ),
      child: Column(
        children: [
          OraurusMascot(stage: stage, size: 45, isSleeping: false),
          const SizedBox(height: 6),
          Text(
            level,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildArrow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Icon(
        AppIcons.chevronRight,
        color: AppColors.warmAmber,
        size: 20,
      ),
    );
  }

  Widget _buildBar(
    String day,
    String timeText,
    double heightFactor, {
    bool isPlaceholder = false,
  }) {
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
          ),
          child: Container(
            width: 32,
            height: isPlaceholder ? 110 : (110 * heightFactor),
            decoration: BoxDecoration(
              color: isPlaceholder ? Colors.transparent : AppColors.forestGreen,
              borderRadius: BorderRadius.circular(8),
              border: isPlaceholder
                  ? Border.all(
                      color: const Color(0xFFDCD7C9),
                      style: BorderStyle.solid,
                    )
                  : null,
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
