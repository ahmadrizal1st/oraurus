import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/blocking_service.dart';
import '../utils/app_icons.dart';

enum AndroidPermission {
  usageStats(
    title: 'Usage Stats Access',
    description: 'Digunakan untuk mendeteksi aplikasi yang sedang dibuka selama sesi fokus.',
    icon: Icons.analytics_outlined,
  ),
  overlay(
    title: 'Overlay Access',
    description: 'Digunakan untuk menampilkan layar blokir overlay saat aplikasi terlarang dibuka.',
    icon: Icons.layers_outlined,
  ),
  batteryOptimization(
    title: 'Nonaktifkan Battery Optimization',
    description: 'Mencegah sistem mematikan layanan blokir saat sesi fokus berlangsung.',
    icon: Icons.battery_alert_outlined,
  );

  final String title;
  final String description;
  final IconData icon;

  const AndroidPermission({
    required this.title,
    required this.description,
    required this.icon,
  });
}

Future<bool> showPermissionRequestScreen(
  BuildContext context,
  BlockingService blockingService,
) async {
  final result = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => PermissionRequestScreen(blockingService: blockingService),
    ),
  );
  return result ?? false;
}

class PermissionRequestScreen extends StatefulWidget {
  final BlockingService blockingService;

  const PermissionRequestScreen({super.key, required this.blockingService});

  @override
  State<PermissionRequestScreen> createState() => _PermissionRequestScreenState();
}

class _PermissionRequestScreenState extends State<PermissionRequestScreen> {
  final Map<AndroidPermission, bool> _permissionStatus = {};
  bool _isChecking = false;

  @override
  void initState() {
    super.initState();
    _checkAllPermissions();
  }

  Future<void> _checkAllPermissions() async {
    setState(() => _isChecking = true);

    final results = await Future.wait([
      widget.blockingService.hasUsageStatsPermission(),
      widget.blockingService.hasOverlayPermission(),
      widget.blockingService.isIgnoringBatteryOptimizations(),
    ]);

    setState(() {
      _permissionStatus[AndroidPermission.usageStats] = results[0];
      _permissionStatus[AndroidPermission.overlay] = results[1];
      _permissionStatus[AndroidPermission.batteryOptimization] = results[2];
      _isChecking = false;
    });
  }

  bool get _allGranted => AndroidPermission.values.every(
        (p) => _permissionStatus[p] == true,
      );

  Future<void> _requestPermission(AndroidPermission permission) async {
    switch (permission) {
      case AndroidPermission.usageStats:
        await widget.blockingService.requestUsageStatsPermission();
      case AndroidPermission.overlay:
        await widget.blockingService.requestOverlayPermission();
      case AndroidPermission.batteryOptimization:
        await widget.blockingService.requestBatteryOptimizationExemption();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = theme.brightness == Brightness.dark
        ? const Color(0xFF091A14)
        : const Color(0xFFFBF8F1);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Izinkan Akses'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context, false),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.warmAmber.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(AppIcons.shield, color: AppColors.warmAmber, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Oraurus membutuhkan izin berikut agar fitur blokir aplikasi berfungsi.',
                      style: TextStyle(
                        color: theme.brightness == Brightness.dark
                            ? const Color(0xFFA8C6BD)
                            : AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (_isChecking)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else ...[
              Expanded(
                child: ListView.separated(
                  itemCount: AndroidPermission.values.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final permission = AndroidPermission.values[index];
                    final granted = _permissionStatus[permission] ?? false;
                    return _PermissionCard(
                      permission: permission,
                      granted: granted,
                      onRequest: granted ? null : () => _requestPermission(permission),
                      onRefresh: _checkAllPermissions,
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _allGranted
                          ? () => Navigator.pop(context, true)
                          : null,
                      child: Text(_allGranted ? 'Mulai Sesi Fokus' : 'Aktifkan Semua Izin'),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  final AndroidPermission permission;
  final bool granted;
  final VoidCallback? onRequest;
  final VoidCallback onRefresh;

  const _PermissionCard({
    required this.permission,
    required this.granted,
    this.onRequest,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardBg = theme.brightness == Brightness.dark
        ? const Color(0xFF10281F)
        : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: granted
              ? AppColors.success.withValues(alpha: 0.4)
              : (theme.brightness == Brightness.dark
                  ? const Color(0xFF1B3D30)
                  : const Color(0xFFEFEBE0)),
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: granted
                  ? AppColors.success.withValues(alpha: 0.12)
                  : (theme.brightness == Brightness.dark
                      ? const Color(0xFF1B3D30)
                      : AppColors.sageGreen),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              granted ? Icons.check_circle : permission.icon,
              color: granted ? AppColors.success : AppColors.forestGreen,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permission.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  permission.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          if (granted)
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(Icons.check_circle, color: AppColors.success, size: 24),
            )
          else ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onRequest,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('Izinkan', style: TextStyle(fontSize: 13)),
            ),
            IconButton(
              icon: const Icon(Icons.refresh, size: 20),
              onPressed: onRefresh,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
          ],
        ],
      ),
    );
  }
}
