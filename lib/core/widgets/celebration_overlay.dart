import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum CelebrationType { streakMilestone, levelUp, badgeUnlock }

class CelebrationData {
  final CelebrationType type;
  final String title;
  final String subtitle;
  final String? imageAsset;
  final String? oldImageAsset;

  const CelebrationData({
    required this.type,
    required this.title,
    required this.subtitle,
    this.imageAsset,
    this.oldImageAsset,
  });
}

void showCelebration(BuildContext context, CelebrationData data) {
  Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      pageBuilder: (_, __, ___) => CelebrationOverlay(data: data),
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 400),
    ),
  );
}

class CelebrationOverlay extends StatefulWidget {
  final CelebrationData data;
  const CelebrationOverlay({super.key, required this.data});

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _mainScale;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _mainScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 0.6, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: _controller.isCompleted
            ? () => Navigator.pop(context)
            : null,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _mainScale,
                builder: (context, child) => Transform.scale(
                  scale: _mainScale.value,
                  child: child,
                ),
                child: _buildImage(),
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: _textFade,
                builder: (context, child) => Opacity(
                  opacity: _textFade.value,
                  child: child,
                ),
                child: Column(
                  children: [
                    Text(
                      widget.data.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: _titleColor(),
                        shadows: [
                          Shadow(
                            color: _titleColor().withValues(alpha: 0.4),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.data.subtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              AnimatedBuilder(
                animation: _textFade,
                builder: (context, _) => Opacity(
                  opacity: _textFade.value * 0.6,
                  child: const Text(
                    'tap anywhere to continue',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white54,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _titleColor() {
    switch (widget.data.type) {
      case CelebrationType.streakMilestone:
        return const Color(0xFFF49F39);
      case CelebrationType.levelUp:
        return const Color(0xFFF49F39);
      case CelebrationType.badgeUnlock:
        return AppColors.warmAmber;
    }
  }

  Widget _buildImage() {
    switch (widget.data.type) {
      case CelebrationType.streakMilestone:
        return _buildStreakAnimation();
      case CelebrationType.levelUp:
        return _buildLevelUpAnimation();
      case CelebrationType.badgeUnlock:
        return _buildBadgeImage();
    }
  }

  Widget _buildStreakAnimation() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final oldScale = _controller.value < 0.5
            ? 1.0
            : 1.0 - (_controller.value - 0.5) * 2;
        final newScale = _controller.value < 0.5 ? 0.0 : (_controller.value - 0.5) * 2;

        return SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (oldScale > 0)
                Transform.scale(
                  scale: oldScale.clamp(0.0, 1.0),
                  child: Image.asset(
                    'assets/illustrations/streak-egg.png',
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ),
              if (newScale > 0)
                Transform.scale(
                  scale: newScale.clamp(0.0, 1.0),
                  child: Image.asset(
                    'assets/illustrations/streak-egg-hatch.png',
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLevelUpAnimation() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final oldScale = _controller.value < 0.5
            ? 1.0
            : 1.0 - (_controller.value - 0.5) * 2;
        final newScale = _controller.value < 0.5 ? 0.0 : (_controller.value - 0.5) * 2;

        return SizedBox(
          width: 160,
          height: 160,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.data.oldImageAsset != null && oldScale > 0)
                Transform.scale(
                  scale: oldScale.clamp(0.0, 1.0),
                  child: Image.asset(
                    widget.data.oldImageAsset!,
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                ),
              if (widget.data.imageAsset != null && newScale > 0)
                Transform.scale(
                  scale: newScale.clamp(0.0, 1.0),
                  child: Image.asset(
                    widget.data.imageAsset!,
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadgeImage() {
    return AnimatedBuilder(
      animation: _mainScale,
      builder: (context, _) => Container(
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.warmAmber.withValues(alpha: 0.15),
          border: Border.all(
            color: AppColors.warmAmber.withValues(alpha: 0.4),
            width: 2,
          ),
        ),
        child: widget.data.imageAsset != null
            ? ClipOval(
                child: Image.asset(
                  widget.data.imageAsset!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              )
            : const Icon(
                Icons.emoji_events,
                size: 64,
                color: AppColors.warmAmber,
              ),
      ),
    );
  }
}
