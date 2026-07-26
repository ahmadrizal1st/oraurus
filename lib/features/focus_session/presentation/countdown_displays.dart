import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class FlipUnit extends StatefulWidget {
  final String value;
  final double size;

  const FlipUnit({super.key, required this.value, required this.size});

  @override
  State<FlipUnit> createState() => _FlipUnitState();
}

class _FlipUnitState extends State<FlipUnit>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  String _shown = '';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _shown = widget.value;
  }

  @override
  void didUpdateWidget(covariant FlipUnit oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _shown = oldWidget.value;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.size * 0.6;
    final h = widget.size * 0.72;
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          // Bottom half (static — always shows current value)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0F3460),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0, height: h / 2,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF0F3460),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
              ),
              alignment: Alignment.topCenter,
              padding: EdgeInsets.only(top: h * 0.08),
              child: Text(
                widget.value,
                style: TextStyle(
                  fontSize: widget.size * 0.32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withValues(alpha: 0.85),
                  height: 1,
                ),
              ),
            ),
          ),
          // Top half with flip animation
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final p = _controller.value;
              final isPhase1 = p <= 0.5;
              final angle = (isPhase1 ? p : 1 - p) * math.pi;
              final displayVal = isPhase1 ? _shown : widget.value;

              return Positioned(
                top: 0, left: 0, right: 0, height: h / 2,
                child: Transform(
                  alignment: Alignment.bottomCenter,
                  transform: Matrix4.rotationX(angle)..setEntry(3, 2, 0.001),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213E),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                    ),
                    alignment: Alignment.bottomCenter,
                    padding: EdgeInsets.only(bottom: h * 0.08),
                    child: Opacity(
                      opacity: p < 0.1 ? 1 - p / 0.1 : p > 0.9 ? (1 - p) / 0.1 : 1,
                      child: Text(
                        displayVal,
                        style: TextStyle(
                          fontSize: widget.size * 0.32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          // Shadow line separator
          Positioned(
            top: h / 2 - 1, left: 2, right: 2,
            child: Container(height: 2, decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius: BorderRadius.circular(1),
            )),
          ),
        ],
      ),
    );
  }
}

class FlipClockTimer extends StatelessWidget {
  final int minutes;
  final int seconds;

  const FlipClockTimer({super.key, required this.minutes, required this.seconds});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.15;
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = seconds.toString().padLeft(2, '0');

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FlipUnit(value: minStr[0], size: size),
        const SizedBox(width: 4),
        FlipUnit(value: minStr[1], size: size),
        Padding(
          padding: EdgeInsets.only(bottom: size * 0.1),
          child: Text(
            ':',
            style: TextStyle(
              fontSize: size * 0.5,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
        ),
        FlipUnit(value: secStr[0], size: size),
        const SizedBox(width: 4),
        FlipUnit(value: secStr[1], size: size),
      ],
    );
  }
}

class DigitalTimer extends StatelessWidget {
  final int minutes;
  final int seconds;

  const DigitalTimer({super.key, required this.minutes, required this.seconds});

  @override
  Widget build(BuildContext context) {
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = seconds.toString().padLeft(2, '0');
    final size = MediaQuery.of(context).size.width * 0.18;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _DigitBlock(value: minStr[0], size: size),
          const SizedBox(width: 4),
          _DigitBlock(value: minStr[1], size: size),
          Padding(
            padding: EdgeInsets.only(bottom: size * 0.08),
            child: Text(
              ':',
              style: TextStyle(
                fontSize: size * 0.6,
                fontWeight: FontWeight.bold,
                color: AppColors.warmAmber,
              ),
            ),
          ),
          _DigitBlock(value: secStr[0], size: size),
          const SizedBox(width: 4),
          _DigitBlock(value: secStr[1], size: size),
        ],
      ),
    );
  }
}

class _DigitBlock extends StatelessWidget {
  final String value;
  final double size;

  const _DigitBlock({required this.value, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size * 0.55,
      height: size * 0.75,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warmAmber.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.warmAmber.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        value,
        style: TextStyle(
          fontSize: size * 0.45,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

class MinimalTimer extends StatelessWidget {
  final int minutes;
  final int seconds;

  const MinimalTimer({super.key, required this.minutes, required this.seconds});

  @override
  Widget build(BuildContext context) {
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = seconds.toString().padLeft(2, '0');
    final size = MediaQuery.of(context).size.width * 0.2;

    return Text(
      '$minStr:$secStr',
      style: TextStyle(
        fontSize: size * 0.55,
        fontWeight: FontWeight.w200,
        color: Colors.white,
        letterSpacing: 6,
      ),
    );
  }
}
