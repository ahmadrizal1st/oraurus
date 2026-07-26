import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/utils/app_icons.dart';

import 'core/theme/app_theme.dart';
import 'core/services/storage_service.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/focus_session/presentation/focus_session_screen.dart';
import 'features/stats/presentation/stats_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/blocklist/presentation/blocklist_screen.dart';
import 'features/blocklist/data/blocklist_provider.dart';
import 'features/focus_session/domain/focus_session.dart';
import 'features/focus_session/data/focus_session_provider.dart';

import 'features/profile/data/user_profile_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = await StorageService.init();

  runApp(
    ProviderScope(
      overrides: [storageServiceProvider.overrideWithValue(storageService)],
      child: const OraurusApp(),
    ),
  );
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainNavigationShell(currentPath: state.uri.path, child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/focus',
          builder: (context, state) => const FocusSessionScreen(),
        ),
        GoRoute(
          path: '/stats',
          builder: (context, state) => const StatsScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/blocklist',
      builder: (context, state) => const BlockListScreen(),
    ),
  ],
);

class NoScrollbarBehavior extends ScrollBehavior {
  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) => child;
}

class OraurusApp extends ConsumerWidget {
  const OraurusApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(
      userProfileProvider.select((p) => p.isDarkMode),
    );

    return MaterialApp.router(
      title: 'Oraurus - Anti-Distraction Blocker',
      debugShowCheckedModeBanner: false,
      scrollBehavior: NoScrollbarBehavior(),
      theme: AppTheme.theme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}

class MainNavigationShell extends ConsumerWidget {
  final Widget child;
  final String currentPath;

  const MainNavigationShell({
    super.key,
    required this.child,
    required this.currentPath,
  });

  int _calculateSelectedIndex() {
    if (currentPath.startsWith('/focus')) return 1;
    if (currentPath.startsWith('/stats')) return 2;
    if (currentPath.startsWith('/profile')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context, WidgetRef ref) {
    final session = ref.read(focusSessionProvider);
    if (session.status == SessionStatus.running) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Sesi sedang berlangsung. Akhiri sesi dulu sebelum navigasi.',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.warmAmber,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/focus');
        break;
      case 2:
        context.go('/stats');
        break;
      case 3:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = _calculateSelectedIndex();
    final isFocusPage = selectedIndex == 1;
    final session = ref.watch(focusSessionProvider);
    final isSessionRunning = session.status == SessionStatus.running;

    return Scaffold(
      extendBody: true,
      backgroundColor: isFocusPage
          ? AppColors.forestGreen
          : Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: SizedBox(
          width: 480,
          child: child,
        ),
      ),
      bottomNavigationBar: isSessionRunning
          ? null
          : Container(
        color: Colors.transparent,
        child: SafeArea(
          child: Container(
            height: 70,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isFocusPage
                  ? AppColors.forestGreenDark
                  : Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(35),
              boxShadow: [
                BoxShadow(
                  color: isFocusPage
                      ? Colors.black.withValues(alpha: 0.25)
                      : AppColors.forestGreen.withValues(alpha: 0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
              border: Border.all(
                color: isFocusPage
                    ? Colors.white.withValues(alpha: 0.15)
                    : Theme.of(context).dividerColor.withValues(alpha: 0.2),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: AppIcons.home,
                  label: 'Home',
                  isSelected: selectedIndex == 0,
                  onTap: () => _onItemTapped(0, context, ref),
                ),
                _NavItem(
                  icon: AppIcons.target,
                  label: 'Focus',
                  isSelected: selectedIndex == 1,
                  onTap: () => _onItemTapped(1, context, ref),
                ),
                _NavItem(
                  icon: AppIcons.barChart2,
                  label: 'Stats',
                  isSelected: selectedIndex == 2,
                  onTap: () => _onItemTapped(2, context, ref),
                ),
                _NavItem(
                  icon: AppIcons.user,
                  label: 'Profile',
                  isSelected: selectedIndex == 3,
                  onTap: () => _onItemTapped(3, context, ref),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.forestGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? Colors.white : AppColors.textMuted,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
