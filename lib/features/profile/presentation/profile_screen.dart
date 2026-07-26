import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/utils/download_helper.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/oraurus_mascot.dart';
import '../../../core/widgets/pin_dialog.dart';
import '../data/user_profile_provider.dart';
import '../../../core/utils/dino_level_helper.dart';
import '../../blocklist/data/blocklist_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  DinoStage _getDinoStage(int level) {
    if (level >= 20) return DinoStage.alphaRex;
    if (level >= 12) return DinoStage.teenRex;
    if (level >= 7) return DinoStage.babyRex;
    if (level >= 2) return DinoStage.hatchling;
    return DinoStage.egg;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(AppIcons.arrowLeft, size: 24),
          onPressed: () {
            context.go('/');
          },
        ),
        title: Image.asset('assets/text.png', height: 40),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(AppIcons.settings, size: 24),
            onPressed: () => _showSettingsModal(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
          bottom: 90,
        ),
        child: Column(
          children: [
            // Circular Dino Avatar Container
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.primaryContainer,
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/illustrations/profile.png',
                  width: 140,
                  height: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: OraurusMascot(
                      stage: _getDinoStage(profile.currentLevel),
                      size: 110,
                      isSleeping: true,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Profile Name & Level Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warmAmber,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Lv. ${profile.currentLevel}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(AppIcons.award, color: Colors.white, size: 14),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),
            Text(
              profile.stageName,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${profile.currentXp} Fosil XP',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.warmAmber,
              ),
            ),

            const SizedBox(height: 10),

            // XP Mini Bar
            SizedBox(
              width: 220,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: DinoLevelHelper.progressInTier(profile.currentXp),
                  minHeight: 8,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.warmAmber,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 3 Stat Summary Cards
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    context: context,
                    icon: AppIcons.clock,
                    title: 'Total Focus',
                    value:
                        '${profile.totalFocusMinutes ~/ 60}h ${profile.totalFocusMinutes % 60}m',
                    subtitle: 'All time',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSummaryCard(
                    context: context,
                    icon: AppIcons.flame,
                    title: 'Current Streak',
                    value: '${profile.currentStreak} days',
                    subtitle: 'Keep it up!',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSummaryCard(
                    context: context,
                    icon: AppIcons.zap,
                    title: 'Fosil XP',
                    value: '${profile.currentXp}',
                    subtitle: 'Total',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Settings & Navigation List Card
            Card(
              child: Column(
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: AppIcons.shield,
                    title: 'Edit Block List',
                    subtitle: 'Manage your blocked apps & sites',
                    onTap: () => context.push('/blocklist'),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(
                      context,
                    ).dividerColor.withValues(alpha: 0.2),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: AppIcons.bell,
                    title: 'Notification Preferences',
                    subtitle: profile.notificationBlockingEnabled
                        ? 'Notification blocking active'
                        : 'Notifications unblocked',
                    onTap: () => _showNotificationModal(context, ref),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(
                      context,
                    ).dividerColor.withValues(alpha: 0.2),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: AppIcons.arrowUpRight,
                    title: 'Export / Import Data',
                    subtitle: 'Backup or restore your data (offline)',
                    onTap: () => _showExportImportModal(context, ref),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(
                      context,
                    ).dividerColor.withValues(alpha: 0.2),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: AppIcons.lock,
                    title: 'Strict Mode Security PIN',
                    subtitle:
                        'PIN: ${profile.pin.replaceAll(RegExp(r'.'), '*')}',
                    onTap: () => _showChangePinModal(context, ref, profile.pin),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(
                      context,
                    ).dividerColor.withValues(alpha: 0.2),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: AppIcons.helpCircle,
                    title: 'Help / Support',
                    subtitle: 'Get help and contact support',
                    onTap: () => _showHelpModal(context),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(
                      context,
                    ).dividerColor.withValues(alpha: 0.2),
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.delete_outline,
                    title: 'Reset All Data',
                    subtitle: 'Clear all focus data & start fresh',
                    onTap: () => _showResetDataDialog(context, ref),
                    isDestructive: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Export Data Button (Offline)
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () => _showExportImportModal(context, ref),
                icon: const Icon(
                  AppIcons.download,
                  color: Colors.white,
                  size: 22,
                ),
                label: const Text(
                  'Export Data (Offline)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.forestGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(AppIcons.lock, color: AppColors.textMuted, size: 14),
                SizedBox(width: 4),
                Text(
                  '100% offline. Your data stays on your device.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              size: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color = isDestructive ? AppColors.error : Theme.of(context).colorScheme.onPrimaryContainer;
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive ? AppColors.error.withValues(alpha: 0.1) : Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: color,
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: isDestructive ? AppColors.error : null),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
      ),
      trailing: Icon(AppIcons.chevronRight, color: isDestructive ? AppColors.error.withValues(alpha: 0.5) : AppColors.textMuted),
    );
  }

  void _showSettingsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final profile = ref.watch(userProfileProvider);
            final theme = Theme.of(context);

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    AppIcons.settings,
                    color: AppColors.warmAmber,
                    size: 36,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Application Settings',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    secondary: Icon(
                      profile.isDarkMode ? AppIcons.moon : AppIcons.sun,
                    ),
                    title: const Text('Theme Mode'),
                    subtitle: Text(
                      profile.isDarkMode
                          ? 'Dark (Midnight Forest)'
                          : 'Light (Dino Green)',
                    ),
                    value: profile.isDarkMode,
                    onChanged: (val) {
                      ref
                          .read(userProfileProvider.notifier)
                          .toggleDarkMode(val);
                    },
                  ),
                  SwitchListTile(
                    secondary: Icon(
                      profile.soundEnabled
                          ? AppIcons.volume2
                          : AppIcons.volumeX,
                    ),
                    title: const Text('Sound & Haptics'),
                    subtitle: Text(
                      profile.soundEnabled ? 'Enabled' : 'Disabled (Muted)',
                    ),
                    value: profile.soundEnabled,
                    onChanged: (val) {
                      ref.read(userProfileProvider.notifier).toggleSound(val);
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showHelpModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                AppIcons.helpCircle,
                color: AppColors.warmAmber,
                size: 36,
              ),
              const SizedBox(height: 12),
              Text(
                'Oraurus Help & Support',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 12),
              Text(
                '• How to level up? Complete focus sessions without cheating.\n'
                '• What is Ora Peduli Mode? Strict mode prevents exiting until timer ends.\n'
                '• Need help? Contact support@oraurus.app',
                style: TextStyle(
                  fontSize: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showResetDataDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.warning_rounded, color: AppColors.error, size: 28),
            SizedBox(width: 10),
            Text('Reset All Data', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          'This will permanently delete all your focus data, XP, level, badges, blocklist, and settings. This action cannot be undone.',
          style: TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
            onPressed: () async {
              await ref.read(storageServiceProvider).clearAll();
              ref.invalidate(userProfileProvider);
              ref.invalidate(storageMutationProvider);
              if (ctx.mounted) Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('All data has been reset.'),
                    backgroundColor: Theme.of(context).colorScheme.inverseSurface,
                  ),
                );
              }
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showChangePinModal(
    BuildContext context,
    WidgetRef ref,
    String currentPin,
  ) async {
    final String? newPin = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => const SetPinDialog(),
    );

    if (newPin != null && newPin.length == 4) {
      ref.read(userProfileProvider.notifier).updatePin(newPin);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Security PIN updated successfully!'),
            backgroundColor: Theme.of(context).colorScheme.inverseSurface,
          ),
        );
      }
    }
  }

  void _showNotificationModal(BuildContext context, WidgetRef ref) {
    final profile = ref.read(userProfileProvider);
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    AppIcons.bellRing,
                    color: AppColors.warmAmber,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Notification Preferences',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Block App Notifications During Session'),
                    subtitle: const Text(
                      'Suppress alert popups when focus session is active',
                    ),
                    value: profile.notificationBlockingEnabled,
                    activeTrackColor: Theme.of(context).colorScheme.primary,
                    onChanged: (val) {
                      ref
                          .read(userProfileProvider.notifier)
                          .toggleNotificationBlocking(val);
                      setModalState(() {});
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showExportImportModal(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                AppIcons.folderSync,
                color: AppColors.warmAmber,
                size: 40,
              ),
              const SizedBox(height: 12),
              Text(
                'Offline Data Backup',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 8),
              Text(
                'Export your block lists, focus stats, and dino XP to a local file, or restore from a previous backup.',
                style: TextStyle(fontSize: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final jsonStr = ref
                        .read(userProfileProvider.notifier)
                        .exportBackup();
                    if (context.mounted) Navigator.pop(context);
                    if (kIsWeb) {
                      downloadFile(jsonStr, 'oraurus_backup.json');
                    } else {
                      await Clipboard.setData(ClipboardData(text: jsonStr));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Backup copied to clipboard!'),
                            backgroundColor: Theme.of(context).colorScheme.inverseSurface,
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(AppIcons.download),
                  label: const Text('Export JSON File'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.any,
                      withData: true,
                    );
                    if (result == null || result.files.isEmpty) return;

                    String content;
                    final file = result.files.single;
                    if (file.bytes != null) {
                      content = String.fromCharCodes(file.bytes!);
                    } else {
                      return;
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
                      final success = await ref
                          .read(userProfileProvider.notifier)
                          .importBackup(content);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              success
                                  ? 'Backup imported successfully!'
                                  : 'Import failed. Invalid backup file.',
                            ),
                            backgroundColor: success
                                ? Theme.of(context).colorScheme.inverseSurface
                                : Theme.of(context).colorScheme.errorContainer,
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(AppIcons.upload),
                  label: const Text('Import Backup File'),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}
