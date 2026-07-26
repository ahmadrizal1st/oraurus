import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/blocklist_icon_helper.dart';
import '../data/blocklist_provider.dart';
import '../domain/blocked_item.dart';

class BlockListScreen extends ConsumerStatefulWidget {
  const BlockListScreen({super.key});

  @override
  ConsumerState<BlockListScreen> createState() => _BlockListScreenState();
}

class _BlockListScreenState extends ConsumerState<BlockListScreen> {
  int _selectedFilter = 0; // 0: All, 1: Apps, 2: Websites

  @override
  Widget build(BuildContext context) {
    final blockedItems = ref.watch(blockListProvider);

    final filteredItems = blockedItems.where((item) {
      if (_selectedFilter == 1) return item.isApp;
      if (_selectedFilter == 2) return !item.isApp;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Block List',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(
              AppIcons.plus,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
            onPressed: () => _showAddDialog(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips (All, Apps, Websites)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                _buildFilterChip('All (${blockedItems.length})', 0),
                const SizedBox(width: 8),
                _buildFilterChip(
                  'Apps (${blockedItems.where((i) => i.isApp).length})',
                  1,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  'Websites (${blockedItems.where((i) => !i.isApp).length})',
                  2,
                ),
              ],
            ),
          ),

          Expanded(
            child: filteredItems.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/illustrations/not-found.png',
                            height: 140,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No Blocked Items Found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Tap + below to select popular apps or add custom domains.',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textMuted,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemCount: filteredItems.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: BlocklistIconHelper.getIconColor(
                                item,
                              ).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Builder(
                              builder: (context) {
                                final assetPath = BlocklistIconHelper.getAssetPath(item);
                                if (assetPath != null) {
                                  return Image.asset(
                                    assetPath,
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) => Icon(
                                      BlocklistIconHelper.getIcon(item),
                                      color: BlocklistIconHelper.getIconColor(item),
                                      size: 24,
                                    ),
                                  );
                                }
                                return Icon(
                                  BlocklistIconHelper.getIcon(item),
                                  color: BlocklistIconHelper.getIconColor(item),
                                  size: 24,
                                );
                              },
                            ),
                          ),
                          title: Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            item.packageOrDomain,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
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
                              IconButton(
                                icon: const Icon(
                                  AppIcons.trash2,
                                  color: AppColors.textMuted,
                                  size: 20,
                                ),
                                onPressed: () {
                                  ref
                                      .read(blockListProvider.notifier)
                                      .removeItem(item.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(context),
        backgroundColor: AppColors.warmAmber,
        icon: const Icon(AppIcons.plus, color: Colors.white),
        label: const Text(
          'Add Blocked Item',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    final isSelected = _selectedFilter == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: isDark ? AppColors.warmAmber : AppColors.forestGreen,
      backgroundColor: isDark ? const Color(0xFF10281F) : AppColors.sageGreen,
      showCheckmark: false,
      side: BorderSide(
        color: isSelected
            ? (isDark ? AppColors.warmAmber : AppColors.forestGreen)
            : (isDark ? const Color(0xFF1B3D30) : const Color(0xFFEFEBE0)),
        width: 1.2,
      ),
      labelStyle: TextStyle(
        color: isSelected
            ? (isDark ? AppColors.forestGreenDark : Colors.white)
            : (isDark ? Colors.white70 : AppColors.textDark),
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedFilter = index;
          });
        }
      },
    );
  }

  void _showAddDialog(BuildContext context) {
    final nameController = TextEditingController();
    final domainController = TextEditingController();
    bool showCustomForm = false;

    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final blockedItems = ref.watch(blockListProvider);

            final popularPresets = [
              (
                name: 'Instagram',
                domain: 'com.instagram.android',
                isApp: true,
                assetPath: 'assets/applications/instagram.png',
                icon: AppIcons.camera,
                color: const Color(0xFFE4405F),
              ),
              (
                name: 'YouTube',
                domain: 'com.google.android.youtube',
                isApp: true,
                assetPath: 'assets/applications/youtube.png',
                icon: AppIcons.video,
                color: const Color(0xFFFF0000),
              ),
              (
                name: 'TikTok',
                domain: 'com.zhiliaoapp.musically',
                isApp: true,
                assetPath: 'assets/applications/tiktok.png',
                icon: AppIcons.film,
                color: const Color(0xFF000000),
              ),
              (
                name: 'X / Twitter',
                domain: 'twitter.com',
                isApp: false,
                assetPath: 'assets/applications/twitter.png',
                icon: AppIcons.atSign,
                color: const Color(0xFF1DA1F2),
              ),
              (
                name: 'Facebook',
                domain: 'com.facebook.katana',
                isApp: true,
                assetPath: 'assets/applications/facebook.png',
                icon: AppIcons.share2,
                color: const Color(0xFF1877F2),
              ),
              (
                name: 'Netflix',
                domain: 'com.netflix.mediaclient',
                isApp: true,
                assetPath: 'assets/applications/netflix.png',
                icon: AppIcons.tv,
                color: const Color(0xFFE50914),
              ),
              (
                name: 'Reddit',
                domain: 'com.reddit.frontpage',
                isApp: true,
                assetPath: 'assets/applications/reddit.png',
                icon: AppIcons.messageCircle,
                color: const Color(0xFFFF4500),
              ),
              (
                name: 'Snapchat',
                domain: 'com.snapchat.android',
                isApp: true,
                assetPath: 'assets/applications/snapchat.png',
                icon: AppIcons.camera,
                color: const Color(0xFFFFFC00),
              ),
              (
                name: 'Discord',
                domain: 'com.discord',
                isApp: true,
                assetPath: 'assets/applications/discord.png',
                icon: AppIcons.messageSquare,
                color: const Color(0xFF5865F2),
              ),
              (
                name: 'Shopee',
                domain: 'com.shopee.id',
                isApp: true,
                assetPath: 'assets/applications/shopee.png',
                icon: AppIcons.award,
                color: const Color(0xFFEE4D2D),
              ),
              (
                name: 'Tokopedia',
                domain: 'com.tokopedia.tkpd',
                isApp: true,
                assetPath: 'assets/applications/tokopedia.png',
                icon: AppIcons.leaf,
                color: const Color(0xFF42B549),
              ),
              (
                name: 'Mobile Legends',
                domain: 'com.mobile.legends',
                isApp: true,
                assetPath: 'assets/applications/mobile_legends.png',
                icon: AppIcons.gamepad2,
                color: const Color(0xFF8E44AD),
              ),
              (
                name: 'PUBG Mobile',
                domain: 'com.tencent.ig',
                isApp: true,
                assetPath: 'assets/applications/pubg_mobile.png',
                icon: AppIcons.target,
                color: const Color(0xFFF39C12),
              ),
              (
                name: 'Free Fire',
                domain: 'com.dts.freefireth',
                isApp: true,
                assetPath: 'assets/applications/free_fire.png',
                icon: AppIcons.flame,
                color: const Color(0xFFE74C3C),
              ),
              (
                name: 'Roblox',
                domain: 'com.roblox.client',
                isApp: true,
                assetPath: 'assets/applications/roblox.png',
                icon: AppIcons.gamepad2,
                color: const Color(0xFFBDC3C7),
              ),
              (
                name: 'Genshin Impact',
                domain: 'com.miHoYo.GenshinImpact',
                isApp: true,
                assetPath: 'assets/applications/genshin_impact.png',
                icon: AppIcons.globe,
                color: const Color(0xFF3498DB),
              ),
            ];

            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Pilih Aplikasi & Website',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(AppIcons.x),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tekan aplikasi untuk langsung menambahkannya ke daftar blokir.',
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 16),

                  if (!showCustomForm) ...[
                    Expanded(
                      child: ListView.separated(
                        itemCount: popularPresets.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final preset = popularPresets[index];
                          final isAlreadyAdded = blockedItems.any(
                            (i) =>
                                i.name.toLowerCase() ==
                                    preset.name.toLowerCase() ||
                                i.packageOrDomain == preset.domain,
                          );

                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ListTile(
                              leading: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: preset.color.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.asset(
                                  preset.assetPath,
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(
                                    preset.icon,
                                    color: preset.color,
                                    size: 24,
                                  ),
                                ),
                              ),
                              title: Text(
                                preset.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                preset.isApp ? 'Aplikasi HP' : 'Situs Website',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isAlreadyAdded
                                      ? Theme.of(context).colorScheme.primaryContainer
                                      : Theme.of(context).colorScheme.primary,
                                  foregroundColor: isAlreadyAdded
                                      ? Theme.of(context).colorScheme.onPrimaryContainer
                                      : Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onPressed: () {
                                  if (!isAlreadyAdded) {
                                    final newItem = BlockedItem(
                                      id: DateTime.now().millisecondsSinceEpoch
                                          .toString(),
                                      name: preset.name,
                                      packageOrDomain: preset.domain,
                                      isApp: preset.isApp,
                                      isEnabled: true,
                                    );
                                    ref
                                        .read(blockListProvider.notifier)
                                        .addItem(newItem);
                                    setSheetState(() {});
                                  }
                                },
                                child: Text(
                                  isAlreadyAdded
                                      ? 'Telah Ditambah'
                                      : '+ Tambah',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Builder(
                        builder: (ctx) {
                          final isDark = Theme.of(ctx).brightness == Brightness.dark;
                          final accentColor = isDark ? AppColors.warmAmber : AppColors.forestGreen;
                          return TextButton.icon(
                            icon: Icon(
                              AppIcons.plusCircle,
                              color: accentColor,
                            ),
                            label: Text(
                              'Tambah Website Custom / URL Lain',
                              style: TextStyle(
                                color: accentColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onPressed: () {
                              setSheetState(() {
                                showCustomForm = true;
                              });
                            },
                          );
                        },
                      ),
                    ),
                  ] else ...[
                    // Custom URL Form
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nama (Contoh: Shopee / Games)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: domainController,
                      decoration: const InputDecoration(
                        labelText: 'Alamat Domain (Contoh: shopee.co.id)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setSheetState(() {
                                showCustomForm = false;
                              });
                            },
                            child: const Text('Kembali'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primary,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              if (nameController.text.isNotEmpty &&
                                  domainController.text.isNotEmpty) {
                                final newItem = BlockedItem(
                                  id: DateTime.now().millisecondsSinceEpoch
                                      .toString(),
                                  name: nameController.text.trim(),
                                  packageOrDomain: domainController.text.trim(),
                                  isApp: false,
                                  isEnabled: true,
                                );
                                ref
                                    .read(blockListProvider.notifier)
                                    .addItem(newItem);
                                Navigator.pop(context);
                              }
                            },
                            child: const Text('Simpan'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
