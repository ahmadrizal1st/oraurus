import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/theme/app_theme.dart';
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
            icon: const Icon(
              LucideIcons.plus,
              color: AppColors.forestGreen,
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
                              color: AppColors.sageGreen,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              item.isApp
                                  ? LucideIcons.layoutGrid
                                  : LucideIcons.globe,
                              color: AppColors.forestGreen,
                              size: 24,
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
                                  LucideIcons.trash2,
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
        icon: const Icon(LucideIcons.plus, color: Colors.white),
        label: const Text(
          'Add Blocked Item',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    final isSelected = _selectedFilter == index;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: AppColors.forestGreen,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : null,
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
                icon: LucideIcons.instagram,
                color: const Color(0xFFE4405F),
              ),
              (
                name: 'YouTube',
                domain: 'com.google.android.youtube',
                isApp: true,
                icon: LucideIcons.youtube,
                color: const Color(0xFFFF0000),
              ),
              (
                name: 'TikTok',
                domain: 'com.zhiliaoapp.musically',
                isApp: true,
                icon: LucideIcons.video,
                color: const Color(0xFF000000),
              ),
              (
                name: 'X / Twitter',
                domain: 'twitter.com',
                isApp: false,
                icon: LucideIcons.twitter,
                color: const Color(0xFF1DA1F2),
              ),
              (
                name: 'Facebook',
                domain: 'com.facebook.katana',
                isApp: true,
                icon: LucideIcons.facebook,
                color: const Color(0xFF1877F2),
              ),
              (
                name: 'Netflix',
                domain: 'com.netflix.mediaclient',
                isApp: true,
                icon: LucideIcons.tv,
                color: const Color(0xFFE50914),
              ),
              (
                name: 'Reddit',
                domain: 'com.reddit.frontpage',
                isApp: true,
                icon: LucideIcons.messageCircle,
                color: const Color(0xFFFF4500),
              ),
              (
                name: 'WhatsApp',
                domain: 'com.whatsapp',
                isApp: true,
                icon: LucideIcons.phoneCall,
                color: const Color(0xFF25D366),
              ),
              (
                name: 'Mobile Games',
                domain: 'com.mobile.legends',
                isApp: true,
                icon: LucideIcons.gamepad2,
                color: const Color(0xFF8E44AD),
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
                        icon: const Icon(LucideIcons.x),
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
                                child: Icon(
                                  preset.icon,
                                  color: preset.color,
                                  size: 24,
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
                                      ? AppColors.sageGreen
                                      : AppColors.forestGreen,
                                  foregroundColor: isAlreadyAdded
                                      ? AppColors.forestGreen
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
                      child: TextButton.icon(
                        icon: const Icon(
                          LucideIcons.plusCircle,
                          color: AppColors.forestGreen,
                        ),
                        label: const Text(
                          'Tambah Website Custom / URL Lain',
                          style: TextStyle(
                            color: AppColors.forestGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          setSheetState(() {
                            showCustomForm = true;
                          });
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
