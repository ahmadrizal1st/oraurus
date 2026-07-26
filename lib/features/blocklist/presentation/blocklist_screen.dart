import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/app_icons.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/blocklist_icon_helper.dart';
import '../../focus_session/data/focus_session_provider.dart';
import '../data/blocklist_provider.dart';
import '../domain/blocked_item.dart';

class BlockListScreen extends ConsumerStatefulWidget {
  const BlockListScreen({super.key});

  @override
  ConsumerState<BlockListScreen> createState() => _BlockListScreenState();
}

class _PresetItem {
  final String name;
  final String domain;
  final bool isApp;
  final String? assetPath;
  final IconData icon;
  final int color;
  _PresetItem({
    required this.name,
    required this.domain,
    required this.isApp,
    this.assetPath,
    required this.icon,
    required this.color,
  });
  Color get colorVal => Color(color);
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
                                final assetPath =
                                    BlocklistIconHelper.getAssetPath(item);
                                if (assetPath != null) {
                                  return Image.asset(
                                    assetPath,
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) => Icon(
                                          BlocklistIconHelper.getIcon(item),
                                          color:
                                              BlocklistIconHelper.getIconColor(
                                                item,
                                              ),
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

  Widget _categoryIcon(String category) {
    final data = switch (category) {
      'Game' => AppIcons.gamepad2,
      'Sosial Media' => AppIcons.messageCircle,
      'Hiburan & Streaming' => AppIcons.tv,
      'Belanja' => AppIcons.award,
      'Website' => AppIcons.globe,
      'Produktivitas & Lainnya' => Icons.email_outlined,
      _ => Icons.apps_outlined,
    };
    return Icon(data, size: 20, color: Theme.of(context).colorScheme.primary);
  }

  void _showInstalledAppsPicker(BuildContext context) {
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (dialogContext) {
        return InstalledAppsPicker(
          onSelect: (item) {
            ref.read(blockListProvider.notifier).addItem(item);
          },
        );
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

            final categoryPresets = [
              (
                category: 'Game',
                items: <_PresetItem>[
                  _PresetItem(name: 'Mobile Legends', domain: 'com.mobile.legends', isApp: true,
                      assetPath: 'assets/applications/mobile_legends.png', icon: AppIcons.gamepad2, color: 0xFF8E44AD),
                  _PresetItem(name: 'PUBG Mobile', domain: 'com.tencent.ig', isApp: true,
                      assetPath: 'assets/applications/pubg_mobile.png', icon: AppIcons.target, color: 0xFFF39C12),
                  _PresetItem(name: 'Free Fire', domain: 'com.dts.freefireth', isApp: true,
                      assetPath: 'assets/applications/free_fire.png', icon: AppIcons.flame, color: 0xFFE74C3C),
                  _PresetItem(name: 'Roblox', domain: 'com.roblox.client', isApp: true,
                      assetPath: 'assets/applications/roblox.png', icon: AppIcons.gamepad2, color: 0xFFBDC3C7),
                  _PresetItem(name: 'Genshin Impact', domain: 'com.miHoYo.GenshinImpact', isApp: true,
                      assetPath: 'assets/applications/genshin_impact.png', icon: AppIcons.globe, color: 0xFF3498DB),
                  _PresetItem(name: 'Call of Duty Mobile', domain: 'com.activision.callofduty.shooter', isApp: true,
                      icon: AppIcons.target, color: 0xFFA93226),
                  _PresetItem(name: 'Clash of Clans', domain: 'com.supercell.clashofclans', isApp: true,
                      icon: AppIcons.shield, color: 0xFF2ECC71),
                  _PresetItem(name: 'Clash Royale', domain: 'com.supercell.clashroyale', isApp: true,
                      icon: AppIcons.shield, color: 0xFFE67E22),
                  _PresetItem(name: 'Candy Crush Saga', domain: 'com.king.candycrushsaga', isApp: true,
                      icon: AppIcons.award, color: 0xFFE91E63),
                  _PresetItem(name: 'Among Us', domain: 'com.innersloth.amongus', isApp: true,
                      icon: AppIcons.users, color: 0xFF9B59B6),
                  _PresetItem(name: 'FIFA Mobile', domain: 'com.ea.gp.fifamobile', isApp: true,
                      icon: AppIcons.target, color: 0xFF27AE60),
                  _PresetItem(name: 'Minecraft', domain: 'com.mojang.minecraftpe', isApp: true,
                      icon: Icons.apps_outlined, color: 0xFF795548),
                  _PresetItem(name: 'Stumble Guys', domain: 'com.kitkagames.fallbuddies', isApp: true,
                      icon: AppIcons.users, color: 0xFFFF6F00),
                  _PresetItem(name: 'Wild Rift (LoL)', domain: 'com.riotgames.league.wildrift', isApp: true,
                      icon: AppIcons.award, color: 0xFFD4AF37),
                  _PresetItem(name: 'eFootball', domain: 'jp.konami.pesam', isApp: true,
                      icon: AppIcons.target, color: 0xFF1565C0),
                ],
              ),
              (
                category: 'Sosial Media',
                items: <_PresetItem>[
                  _PresetItem(name: 'Instagram', domain: 'com.instagram.android', isApp: true,
                      assetPath: 'assets/applications/instagram.png', icon: AppIcons.camera, color: 0xFFE4405F),
                  _PresetItem(name: 'TikTok', domain: 'com.zhiliaoapp.musically', isApp: true,
                      assetPath: 'assets/applications/tiktok.png', icon: AppIcons.film, color: 0xFF000000),
                  _PresetItem(name: 'Facebook', domain: 'com.facebook.katana', isApp: true,
                      assetPath: 'assets/applications/facebook.png', icon: AppIcons.share2, color: 0xFF1877F2),
                  _PresetItem(name: 'X / Twitter', domain: 'twitter.com', isApp: false,
                      assetPath: 'assets/applications/twitter.png', icon: AppIcons.atSign, color: 0xFF1DA1F2),
                  _PresetItem(name: 'Snapchat', domain: 'com.snapchat.android', isApp: true,
                      assetPath: 'assets/applications/snapchat.png', icon: AppIcons.camera, color: 0xFFFFFC00),
                  _PresetItem(name: 'WhatsApp', domain: 'com.whatsapp', isApp: true,
                      assetPath: 'assets/applications/whatsapp.png', icon: AppIcons.messageCircle, color: 0xFF25D366),
                  _PresetItem(name: 'Telegram', domain: 'org.telegram.messenger', isApp: true,
                      icon: AppIcons.messageSquare, color: 0xFF0088CC),
                  _PresetItem(name: 'Messenger', domain: 'com.facebook.orca', isApp: true,
                      icon: AppIcons.messageCircle, color: 0xFF006AFF),
                  _PresetItem(name: 'LINE', domain: 'jp.naver.line.android', isApp: true,
                      icon: AppIcons.messageSquare, color: 0xFF00C300),
                  _PresetItem(name: 'Discord', domain: 'com.discord', isApp: true,
                      assetPath: 'assets/applications/discord.png', icon: AppIcons.messageSquare, color: 0xFF5865F2),
                  _PresetItem(name: 'Pinterest', domain: 'com.pinterest', isApp: true,
                      icon: Icons.image_outlined, color: 0xFFBD081C),
                  _PresetItem(name: 'Threads', domain: 'com.instagram.threads', isApp: true,
                      icon: AppIcons.messageCircle, color: 0xFF101010),
                  _PresetItem(name: 'BeReal', domain: 'com.bereal.ft', isApp: true,
                      icon: AppIcons.camera, color: 0xFF000000),
                ],
              ),
              (
                category: 'Hiburan & Streaming',
                items: <_PresetItem>[
                  _PresetItem(name: 'YouTube', domain: 'com.google.android.youtube', isApp: true,
                      assetPath: 'assets/applications/youtube.png', icon: AppIcons.video, color: 0xFFFF0000),
                  _PresetItem(name: 'Netflix', domain: 'com.netflix.mediaclient', isApp: true,
                      assetPath: 'assets/applications/netflix.png', icon: AppIcons.tv, color: 0xFFE50914),
                  _PresetItem(name: 'Reddit', domain: 'com.reddit.frontpage', isApp: true,
                      assetPath: 'assets/applications/reddit.png', icon: AppIcons.messageCircle, color: 0xFFFF4500),
                  _PresetItem(name: 'Spotify', domain: 'com.spotify.music', isApp: true,
                      icon: Icons.headphones_outlined, color: 0xFF1DB954),
                  _PresetItem(name: 'Disney+ Hotstar', domain: 'com.disney.disneyplus', isApp: true,
                      icon: AppIcons.tv, color: 0xFF113CCF),
                  _PresetItem(name: 'HBO Max', domain: 'com.hbo.hbonow', isApp: true,
                      icon: AppIcons.tv, color: 0xFF5822B4),
                  _PresetItem(name: 'Amazon Prime Video', domain: 'com.amazon.amazonvideo.livingroom', isApp: true,
                      icon: AppIcons.tv, color: 0xFF00A8E1),
                  _PresetItem(name: 'Viu', domain: 'com.vuclip.viu', isApp: true,
                      icon: AppIcons.video, color: 0xFFFF5722),
                  _PresetItem(name: 'Vidio', domain: 'com.vidio.android', isApp: true,
                      icon: AppIcons.video, color: 0xFFE53935),
                  _PresetItem(name: 'Twitch', domain: 'tv.twitch.android.app', isApp: true,
                      icon: AppIcons.video, color: 0xFF9146FF),
                  _PresetItem(name: 'YouTube Music', domain: 'com.google.android.apps.youtube.music', isApp: true,
                      icon: Icons.headphones_outlined, color: 0xFFFF0000),
                ],
              ),
              (
                category: 'Belanja',
                items: <_PresetItem>[
                  _PresetItem(name: 'Shopee', domain: 'com.shopee.id', isApp: true,
                      assetPath: 'assets/applications/shopee.png', icon: AppIcons.award, color: 0xFFEE4D2D),
                  _PresetItem(name: 'Tokopedia', domain: 'com.tokopedia.tkpd', isApp: true,
                      assetPath: 'assets/applications/tokopedia.png', icon: AppIcons.leaf, color: 0xFF42B549),
                  _PresetItem(name: 'Lazada', domain: 'com.lazada.android', isApp: true,
                      icon: AppIcons.award, color: 0xFF0F146E),
                  _PresetItem(name: 'Bukalapak', domain: 'com.bukalapak.android', isApp: true,
                      icon: AppIcons.leaf, color: 0xFFD50000),
                  _PresetItem(name: 'Blibli', domain: 'com.blibli.mobile', isApp: true,
                      icon: AppIcons.award, color: 0xFF00A650),
                  _PresetItem(name: 'Zalora', domain: 'com.zalora.android', isApp: true,
                      icon: AppIcons.award, color: 0xFF69BD45),
                  _PresetItem(name: 'Traveloka', domain: 'com.traveloka.android', isApp: true,
                      icon: AppIcons.globe, color: 0xFF2E3E82),
                ],
              ),
              (
                category: 'Website',
                items: <_PresetItem>[
                  _PresetItem(name: 'Twitter / X', domain: 'twitter.com', isApp: false,
                      icon: AppIcons.atSign, color: 0xFF1DA1F2),
                  _PresetItem(name: 'Instagram', domain: 'instagram.com', isApp: false,
                      icon: AppIcons.camera, color: 0xFFE4405F),
                  _PresetItem(name: 'YouTube', domain: 'youtube.com', isApp: false,
                      icon: AppIcons.video, color: 0xFFFF0000),
                  _PresetItem(name: 'TikTok', domain: 'tiktok.com', isApp: false,
                      icon: AppIcons.film, color: 0xFF000000),
                  _PresetItem(name: 'Facebook', domain: 'facebook.com', isApp: false,
                      icon: AppIcons.share2, color: 0xFF1877F2),
                  _PresetItem(name: 'Reddit', domain: 'reddit.com', isApp: false,
                      icon: AppIcons.messageCircle, color: 0xFFFF4500),
                  _PresetItem(name: 'Netflix', domain: 'netflix.com', isApp: false,
                      icon: AppIcons.tv, color: 0xFFE50914),
                  _PresetItem(name: 'Snapchat', domain: 'snapchat.com', isApp: false,
                      icon: AppIcons.camera, color: 0xFFFFFC00),
                  _PresetItem(name: 'Discord', domain: 'discord.com', isApp: false,
                      icon: AppIcons.messageSquare, color: 0xFF5865F2),
                  _PresetItem(name: 'Shopee', domain: 'shopee.co.id', isApp: false,
                      icon: AppIcons.award, color: 0xFFEE4D2D),
                  _PresetItem(name: 'Tokopedia', domain: 'tokopedia.com', isApp: false,
                      icon: AppIcons.leaf, color: 0xFF42B549),
                ],
              ),
              (
                category: 'Produktivitas & Lainnya',
                items: <_PresetItem>[
                  _PresetItem(name: 'Gmail', domain: 'com.google.android.gm', isApp: true,
                      icon: Icons.email_outlined, color: 0xFFD44638),
                  _PresetItem(name: 'LinkedIn', domain: 'com.linkedin.android', isApp: true,
                      icon: AppIcons.users, color: 0xFF0077B5),
                  _PresetItem(name: 'WhatsApp Business', domain: 'com.whatsapp.w4b', isApp: true,
                      icon: AppIcons.messageCircle, color: 0xFF25D366),
                  _PresetItem(name: 'Chrome', domain: 'com.android.chrome', isApp: true,
                      icon: AppIcons.globe, color: 0xFF4285F4),
                  _PresetItem(name: 'Opera', domain: 'com.opera.browser', isApp: true,
                      icon: AppIcons.globe, color: 0xFFFF1B2D),
                  _PresetItem(name: 'Samsung Internet', domain: 'com.sec.android.app.sbrowser', isApp: true,
                      icon: AppIcons.globe, color: 0xFF512BD4),
                ],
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
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          for (final cat in categoryPresets) ...[
                            Padding(
                              padding: const EdgeInsets.only(top: 4, bottom: 6),
                              child: Row(
                                children: [
                                  _categoryIcon(cat.category),
                                  const SizedBox(width: 8),
                                  Text(
                                    cat.category,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ...cat.items.map((preset) {
                              final isAlreadyAdded = blockedItems.any(
                                (i) =>
                                    i.name.toLowerCase() ==
                                        preset.name.toLowerCase() ||
                                    i.packageOrDomain == preset.domain,
                              );
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: ListTile(
                                    dense: true,
                                    visualDensity: VisualDensity.compact,
                                    leading: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: preset.colorVal.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: preset.assetPath != null
                                          ? Image.asset(
                                              preset.assetPath!,
                                              width: 22,
                                              height: 22,
                                              fit: BoxFit.contain,
                                              errorBuilder: (context, error, stackTrace) =>
                                                  Icon(preset.icon, color: preset.colorVal, size: 22),
                                            )
                                          : Icon(preset.icon, color: preset.colorVal, size: 22),
                                    ),
                                    title: Text(preset.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                                    subtitle: Text(
                                      preset.isApp ? 'Aplikasi HP' : 'Situs Website',
                                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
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
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                        padding: const EdgeInsets.symmetric(horizontal: 10),
                                        minimumSize: Size(0, 30),
                                      ),
                                      onPressed: () {
                                        if (!isAlreadyAdded) {
                                          ref.read(blockListProvider.notifier).addItem(
                                            BlockedItem(
                                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                                              name: preset.name,
                                              packageOrDomain: preset.domain,
                                              isApp: preset.isApp,
                                              isEnabled: true,
                                            ),
                                          );
                                          setSheetState(() {});
                                        }
                                      },
                                      child: Text(isAlreadyAdded ? 'Telah Ditambah' : '+ Tambah', style: const TextStyle(fontSize: 12)),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                          const SizedBox(height: 6),
                          // Pilih Aplikasi Terinstall
                          Center(
                            child: Builder(
                              builder: (ctx) {
                                final isDark = Theme.of(ctx).brightness == Brightness.dark;
                                final accentColor = isDark ? AppColors.warmAmber : AppColors.forestGreen;
                                return TextButton.icon(
                                  icon: Icon(Icons.phone_android, color: accentColor),
                                  label: Text(
                                    'Pilih dari Aplikasi Terinstall',
                                    style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    _showInstalledAppsPicker(context);
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 6),
                          Center(
                            child: Builder(
                              builder: (ctx) {
                                final isDark = Theme.of(ctx).brightness == Brightness.dark;
                                final accentColor = isDark ? AppColors.warmAmber : AppColors.forestGreen;
                                return TextButton.icon(
                                  icon: Icon(AppIcons.plusCircle, color: accentColor),
                                  label: Text(
                                    'Tambah Website Custom / URL Lain',
                                    style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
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
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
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

class InstalledAppsPicker extends ConsumerStatefulWidget {
  final ValueChanged<BlockedItem> onSelect;

  const InstalledAppsPicker({super.key, required this.onSelect});

  @override
  ConsumerState<InstalledAppsPicker> createState() => _InstalledAppsPickerState();
}

class _InstalledAppsPickerState extends ConsumerState<InstalledAppsPicker> {
  late Future<List<BlockedItem>> _appsFuture;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _appsFuture = ref.read(blockingServiceProvider).getInstalledApps();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: double.maxFinite,
          height: MediaQuery.of(context).size.height * 0.8,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Pilih Aplikasi Terinstall',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(AppIcons.x),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari aplikasi...',
                    prefixIcon: Icon(Icons.search, size: 20),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
                ),
              ),
              Expanded(
                child: FutureBuilder<List<BlockedItem>>(
                  future: _appsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text('Gagal memuat aplikasi: ${snapshot.error}'),
                        ),
                      );
                    }
                    final apps = snapshot.data ?? [];
                    final filtered = apps.where((a) =>
                        a.name.toLowerCase().contains(_searchQuery) ||
                        a.packageOrDomain.toLowerCase().contains(_searchQuery)).toList();
                    if (filtered.isEmpty) {
                      return const Center(child: Text('Tidak ada aplikasi ditemukan'));
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => Divider(height: 1, color: Theme.of(context).dividerColor.withValues(alpha: 0.3)),
                      itemBuilder: (context, index) {
                        final app = filtered[index];
                        final isAlreadyAdded = ref.watch(blockListProvider).any(
                          (i) => i.packageOrDomain == app.packageOrDomain,
                        );
                        return ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.phone_android, size: 20, color: Theme.of(context).colorScheme.onPrimaryContainer),
                          ),
                          title: Text(app.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(app.packageOrDomain, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isAlreadyAdded
                                  ? Theme.of(context).colorScheme.primaryContainer
                                  : Theme.of(context).colorScheme.primary,
                              foregroundColor: isAlreadyAdded
                                  ? Theme.of(context).colorScheme.onPrimaryContainer
                                  : Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            onPressed: isAlreadyAdded ? null : () {
                              widget.onSelect(BlockedItem(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                name: app.name,
                                packageOrDomain: app.packageOrDomain,
                                isApp: true,
                                isEnabled: true,
                              ));
                              Navigator.pop(context);
                            },
                            child: Text(isAlreadyAdded ? 'Sudah' : '+ Tambah'),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
