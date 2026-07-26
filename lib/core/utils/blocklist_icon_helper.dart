import 'package:flutter/material.dart';
import '../utils/app_icons.dart';
import '../theme/app_theme.dart';
import '../../features/blocklist/domain/blocked_item.dart';

class BlocklistIconHelper {
  static IconData getIcon(BlockedItem item) {
    final nameLower = item.name.toLowerCase();
    final domainLower = item.packageOrDomain.toLowerCase();

    if (nameLower.contains('instagram') || domainLower.contains('instagram')) {
      return AppIcons.camera;
    }
    if (nameLower.contains('youtube') || domainLower.contains('youtube')) {
      return AppIcons.video;
    }
    if (nameLower.contains('tiktok') || domainLower.contains('tiktok')) {
      return AppIcons.music2;
    }
    if (nameLower.contains('twitter') ||
        domainLower.contains('twitter') ||
        nameLower.contains('x.com')) {
      return AppIcons.atSign;
    }
    if (nameLower.contains('reddit') || domainLower.contains('reddit')) {
      return AppIcons.messageSquare;
    }
    if (nameLower.contains('facebook') || domainLower.contains('facebook')) {
      return AppIcons.users;
    }

    return item.isApp ? AppIcons.settings : AppIcons.globe;
  }

  static Color getIconColor(BlockedItem item) {
    final nameLower = item.name.toLowerCase();
    final domainLower = item.packageOrDomain.toLowerCase();

    if (nameLower.contains('instagram') || domainLower.contains('instagram')) {
      return const Color(0xFFE4405F);
    }
    if (nameLower.contains('youtube') || domainLower.contains('youtube')) {
      return const Color(0xFFFF0000);
    }
    if (nameLower.contains('tiktok') || domainLower.contains('tiktok')) {
      return const Color(0xFF00F2FE);
    }
    if (nameLower.contains('twitter') ||
        domainLower.contains('twitter') ||
        nameLower.contains('x.com')) {
      return const Color(0xFF1DA1F2);
    }
    if (nameLower.contains('reddit') || domainLower.contains('reddit')) {
      return const Color(0xFFFF4500);
    }
    if (nameLower.contains('facebook') || domainLower.contains('facebook')) {
      return const Color(0xFF1877F2);
    }

    return AppColors.forestGreen;
  }

  static String? getAssetPath(BlockedItem item) {
    final nameLower = item.name.toLowerCase();
    final domainLower = item.packageOrDomain.toLowerCase();

    if (nameLower.contains('instagram') || domainLower.contains('instagram')) {
      return 'assets/applications/instagram.png';
    }
    if (nameLower.contains('youtube') || domainLower.contains('youtube')) {
      return 'assets/applications/youtube.png';
    }
    if (nameLower.contains('tiktok') || domainLower.contains('tiktok')) {
      return 'assets/applications/tiktok.png';
    }
    if (nameLower.contains('twitter') ||
        domainLower.contains('twitter') ||
        nameLower.contains('x.com')) {
      return 'assets/applications/twitter.png';
    }
    if (nameLower.contains('facebook') || domainLower.contains('facebook')) {
      return 'assets/applications/facebook.png';
    }
    if (nameLower.contains('netflix') || domainLower.contains('netflix')) {
      return 'assets/applications/netflix.png';
    }
    if (nameLower.contains('reddit') || domainLower.contains('reddit')) {
      return 'assets/applications/reddit.png';
    }
    if (nameLower.contains('snapchat') || domainLower.contains('snapchat')) {
      return 'assets/applications/snapchat.png';
    }
    if (nameLower.contains('discord') || domainLower.contains('discord')) {
      return 'assets/applications/discord.png';
    }
    if (nameLower.contains('shopee') || domainLower.contains('shopee')) {
      return 'assets/applications/shopee.png';
    }
    if (nameLower.contains('tokopedia') || domainLower.contains('tokopedia')) {
      return 'assets/applications/tokopedia.png';
    }
    if (nameLower.contains('mobile legends') ||
        domainLower.contains('mobile.legends')) {
      return 'assets/applications/mobile_legends.png';
    }
    if (nameLower.contains('pubg') ||
        domainLower.contains('pubgmobile') ||
        domainLower.contains('tencent.ig')) {
      return 'assets/applications/pubg_mobile.png';
    }
    if (nameLower.contains('free fire') || domainLower.contains('freefire')) {
      return 'assets/applications/free_fire.png';
    }
    if (nameLower.contains('roblox') || domainLower.contains('roblox')) {
      return 'assets/applications/roblox.png';
    }
    if (nameLower.contains('genshin') || domainLower.contains('genshin')) {
      return 'assets/applications/genshin_impact.png';
    }
    if (nameLower.contains('whatsapp') || domainLower.contains('whatsapp')) {
      return 'assets/applications/whatsapp.png';
    }

    return null;
  }
}
