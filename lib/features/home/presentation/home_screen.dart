import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/blocklist_icon_helper.dart';
import '../../../core/widgets/pin_dialog.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../../profile/data/user_profile_provider.dart';
import '../../focus_session/data/focus_session_provider.dart';
import '../../focus_session/domain/focus_session.dart';
import '../../stats/data/stats_provider.dart';
import '../../stats/domain/session_stats.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _hasShownPinSetup = false;

  void _showSetPinDialog(BuildContext context) {
    showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const SetPinDialog(
        title: 'Set Your Security PIN',
        subtitle: 'Create a 4-digit PIN to protect your focus sessions. '
            'You will need this to bypass blocked apps in strict mode.',
      ),
    ).then((newPin) {
      if (newPin != null && newPin.length == 4 && mounted) {
        ref.read(userProfileProvider.notifier).updatePin(newPin);
      }
    });
  }

  void _showNotificationModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/illustrations/not-found.png', height: 110),
              const SizedBox(height: 12),
              const Text(
                'Notifications & Alerts',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'No new notifications right now. Stay focused and keep your streak alive!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.textMuted),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Got it!'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(userProfileProvider);
    if (profile.pin.isEmpty && !_hasShownPinSetup) {
      _hasShownPinSetup = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showSetPinDialog(context);
      });
    }
    final blockedItems = ref.watch(blockListProvider);
    final session = ref.watch(focusSessionProvider);
    final stats = ref.watch(statsProvider);

    final todayStat = stats.weeklyBreakdown.firstWhere(
      (d) => d.isToday,
      orElse: () => const DailyFocusStat(dayName: 'Today', focusMinutes: 0),
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Image.asset('assets/text.png', height: 40),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(AppIcons.bell, size: 24),
            onPressed: () {
              _showNotificationModal(context);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 18,
          bottom: 90,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Hero Banner with Mascot & Speech Bubble
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyLarge?.color ??
                                AppColors.textDark,
                          ),
                          children: [
                            TextSpan(
                              text: 'Hey there! 👋\n',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.color,
                                height: 1.2,
                              ),
                            ),
                            TextSpan(
                              text: 'Stay focused,\nbe ',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.color,
                                height: 1.2,
                              ),
                            ),
                            TextSpan(
                              text: session.status == SessionStatus.running
                                  ? 'in the zone!'
                                  : 'unstoppable.',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.warmAmber,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  'assets/illustrations/babydino-greeting.png',
                  width: 140,
                  height: 140,
                  fit: BoxFit.contain,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Start Focus Session CTA Button
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.go('/focus');
                },
                icon: Icon(
                  session.status == SessionStatus.running
                      ? AppIcons.pauseCircle
                      : AppIcons.play,
                  size: 24,
                ),
                label: Text(
                  session.status == SessionStatus.running
                      ? 'View Session (${(session.targetDurationSeconds - session.elapsedSeconds) ~/ 60}m remaining)'
                      : 'Start Focus Session',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: session.status == SessionStatus.running
                      ? AppColors.forestGreen
                      : AppColors.warmAmber,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Card 1: Your Streak
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Your Streak',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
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
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: stats.weeklyBreakdown.map((day) {
                        return _StreakDay(
                          day: day.dayName,
                          isCompleted: day.hasCompletedSession,
                          isEgg: !day.hasCompletedSession,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 2: Today's Focus Metrics
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Today's Focus",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  AppIcons.clock,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${todayStat.focusMinutes ~/ 60}h ${todayStat.focusMinutes % 60}m',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Text(
                                    'Time Focused',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 40,
                          width: 1,
                          color: Theme.of(context).dividerColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  AppIcons.target,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${stats.weeklyBreakdown.where((d) => d.hasCompletedSession).length}',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Text(
                                    'Active Days\nThis Week',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textMuted,
                                      height: 1.1,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Daily Goal',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${stats.todayFocusMinutes} / ${stats.dailyGoalMinutes} min',
                                style: TextStyle(
                                  fontSize: 14,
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
                          if (stats.dailyGoalAchieved)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: const [
                                  Text(
                                    'Goal reached!',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.forestGreen,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 3: Blocked Apps & Sites Preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Blocked Apps & Sites',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.push('/blocklist');
                          },
                          child: Row(
                            children: const [
                              Text(
                                'Manage',
                                style: TextStyle(
                                  fontSize: 15,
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
                    const SizedBox(height: 12),
                    if (blockedItems.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/illustrations/not-found.png',
                              height: 100,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'No apps or websites blocked yet.',
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => context.push('/blocklist'),
                              icon: const Icon(AppIcons.plus, size: 18),
                              label: const Text('Add Item to Block List'),
                            ),
                          ],
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: blockedItems.take(4).length,
                        separatorBuilder: (context, index) => Divider(
                          height: 1,
                          color: Theme.of(
                            context,
                          ).dividerColor.withValues(alpha: 0.3),
                        ),
                        itemBuilder: (context, index) {
                          final item = blockedItems[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: BlocklistIconHelper.getIconColor(
                                      item,
                                    ).withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Builder(
                                    builder: (context) {
                                      final assetPath =
                                          BlocklistIconHelper.getAssetPath(
                                            item,
                                          );
                                      if (assetPath != null) {
                                        return Image.asset(
                                          assetPath,
                                          width: 20,
                                          height: 20,
                                          fit: BoxFit.contain,
                                          errorBuilder:
                                              (
                                                context,
                                                error,
                                                stackTrace,
                                              ) => Icon(
                                                BlocklistIconHelper.getIcon(
                                                  item,
                                                ),
                                                color:
                                                    BlocklistIconHelper.getIconColor(
                                                      item,
                                                    ),
                                                size: 20,
                                              ),
                                        );
                                      }
                                      return Icon(
                                        BlocklistIconHelper.getIcon(item),
                                        color: BlocklistIconHelper.getIconColor(
                                          item,
                                        ),
                                        size: 20,
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Switch(
                                  value: item.isEnabled,
                                  activeTrackColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  onChanged: (val) {
                                    ref
                                        .read(blockListProvider.notifier)
                                        .toggleItem(item.id);
                                  },
                                ),
                              ],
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
}

class _StreakDay extends StatelessWidget {
  final String day;
  final bool isCompleted;
  final bool isEgg;

  const _StreakDay({
    required this.day,
    this.isCompleted = false,
    this.isEgg = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          isEgg
              ? 'assets/illustrations/streak-egg.png'
              : 'assets/illustrations/streak-egg-hatch.png',
          width: 32,
          height: 32,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 6),
        Text(
          day,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
