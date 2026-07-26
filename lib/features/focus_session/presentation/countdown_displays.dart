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
  static const _cardColor = Color(0xFF0B1A30);
  static const _topColor = Color(0xFF132744);
  static const _bottomColor = Color(0xFF0E1F38);

  late AnimationController _ctrl;
  String? _prev;
  bool _animating = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
    _ctrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) setState(() { _animating = false; _prev = null; });
    });
  }

  @override
  void didUpdateWidget(FlipUnit old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value && !_animating) {
      _prev = old.value;
      _animating = true;
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _digit(String d, double fs, Color c) {
    return Text(d, style: TextStyle(fontSize: fs, fontWeight: FontWeight.w900, color: c, fontFamily: 'monospace'));
  }

  @override
  Widget build(BuildContext context) {
    final cw = widget.size * 0.6;
    final ch = widget.size * 0.72;
    final half = ch / 2;
    final fs = widget.size * 0.28;
    final rad = 7.0;

    return SizedBox(
      width: cw,
      height: ch,
      child: Stack(
        children: [
          // outer card
          Container(
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(rad),
              border: Border.all(color: Colors.white12),
            ),
          ),
          // bottom half (static)
          Positioned(
            bottom: 0, left: 0, right: 0, height: half,
            child: Container(
              decoration: BoxDecoration(
                color: _bottomColor,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(rad)),
              ),
              alignment: Alignment.center,
              child: _digit(widget.value, fs, Colors.white38),
            ),
          ),
          // top half (static)
          Positioned(
            top: 0, left: 0, right: 0, height: half,
            child: Container(
              decoration: BoxDecoration(
                color: _topColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(rad)),
              ),
              alignment: Alignment.center,
              child: _digit(widget.value, fs, Colors.white),
            ),
          ),
          // flipping card (z-layering via "after" in stack)
          if (_animating)
            Positioned(
              top: 0, left: 0, right: 0, height: half,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(rad)),
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, __) {
                    final p = _ctrl.value;
                    final phase1 = p <= 0.5;
                    final angle = (phase1 ? p : 1 - p) * math.pi;
                    final val = phase1 ? (_prev ?? widget.value) : widget.value;
                    // phase1 = old digit folding down, phase2 = new digit folding up
                    final visible = angle < math.pi * 0.95;
                    return Transform(
                      alignment: Alignment.bottomCenter,
                      transform: Matrix4.rotationX(angle.clamp(0, math.pi * 0.99))..setEntry(3, 2, 0.0018),
                      child: visible
                          ? Container(
                              decoration: BoxDecoration(
                                color: phase1 ? _topColor : _bottomColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black45,
                                    blurRadius: 6,
                                    offset: Offset(0, -1 * (phase1 ? p : 1 - p) * 4),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: _digit(val, fs, Colors.white),
                            )
                          : const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ),
          // center hinge
          Positioned(
            top: half - 1, left: 2, right: 2,
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(1),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 2, offset: Offset(0, 1))],
              ),
            ),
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
