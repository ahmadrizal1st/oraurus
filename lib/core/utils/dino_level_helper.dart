/// Single source of truth untuk mapping XP -> Level -> Nama Stage Dino.
/// Dipakai oleh UserProfileNotifier (saat hitung level baru)
/// dan ProfileScreen (saat menentukan ilustrasi mascot).
class DinoLevelInfo {
  final int level;
  final String stageName;
  const DinoLevelInfo(this.level, this.stageName);
}

class DinoLevelHelper {
  // Urutan DESCENDING (XP tertinggi di atas) — jangan diubah urutannya!
  // fromXp() iterasi dari atas, return pertama yang cocok (xp >= minXp).
  static const List<(int minXp, int level, String stage)> _tiers = [
    (3000, 20, 'Alpha Rex'),
    (2000, 12, 'Teen Rex'),
    (1000, 7, 'Baby Rex'),
    (300, 2, 'Hatchling'),
    (0, 1, 'Dino Egg'),
  ];

  static DinoLevelInfo fromXp(int xp) {
    for (final tier in _tiers) {
      if (xp >= tier.$1) {
        return DinoLevelInfo(tier.$2, tier.$3);
      }
    }
    return const DinoLevelInfo(1, 'Dino Egg');
  }

  /// Progress 0.0-1.0 di dalam tier saat ini (bukan total/3000 flat).
  static double progressInTier(int xp) {
    // Urutan ascending untuk kalkulasi progress
    final sorted = [..._tiers]..sort((a, b) => a.$1.compareTo(b.$1));
    for (int i = 0; i < sorted.length; i++) {
      final isLast = i == sorted.length - 1;
      final tierMin = sorted[i].$1;
      final tierMax = isLast ? null : sorted[i + 1].$1;
      if (tierMax == null || xp < tierMax) {
        if (tierMax == null) return 1.0; // tier tertinggi
        return (xp - tierMin) / (tierMax - tierMin);
      }
    }
    return 1.0;
  }
}
