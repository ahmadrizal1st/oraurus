import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum DinoStage { egg, hatchling, babyRex, teenRex, alphaRex }

class OraurusMascot extends StatelessWidget {
  final DinoStage stage;
  final double size;
  final String? speechBubbleText;
  final bool isSleeping;
  final bool isCrossedArms;

  const OraurusMascot({
    super.key,
    this.stage = DinoStage.babyRex,
    this.size = 180,
    this.speechBubbleText,
    this.isSleeping = true,
    this.isCrossedArms = true,
  });

  String _getAssetPath(DinoStage stage, bool isSleeping) {
    switch (stage) {
      case DinoStage.egg:
        return 'assets/illustrations/egg.png';
      case DinoStage.hatchling:
        return 'assets/illustrations/egg-hatch.png';
      case DinoStage.babyRex:
        return isSleeping
            ? 'assets/illustrations/babydino-focus.png'
            : 'assets/illustrations/babydino-greeting.png';
      case DinoStage.teenRex:
        return 'assets/illustrations/teen-rex.png';
      case DinoStage.alphaRex:
        return 'assets/illustrations/alpha-rex.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (speechBubbleText != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.forestGreen.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: const Color(0xFFEFEBE0), width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.favorite,
                  color: AppColors.forestGreen,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  speechBubbleText!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        SizedBox(
          width: size,
          height: size,
          child: Image.asset(
            _getAssetPath(stage, isSleeping),
            width: size,
            height: size,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return CustomPaint(
                painter: MascotPainter(
                  stage: stage,
                  isSleeping: isSleeping,
                  isCrossedArms: isCrossedArms,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class MascotPainter extends CustomPainter {
  final DinoStage stage;
  final bool isSleeping;
  final bool isCrossedArms;

  MascotPainter({
    required this.stage,
    required this.isSleeping,
    required this.isCrossedArms,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (stage) {
      case DinoStage.egg:
        _drawEgg(canvas, size);
        break;
      case DinoStage.hatchling:
        _drawHatchling(canvas, size);
        break;
      case DinoStage.babyRex:
      case DinoStage.teenRex:
      case DinoStage.alphaRex:
        _drawDino(canvas, size);
        break;
    }
  }

  void _drawDino(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background highlight circle behind dino head
    final bgPaint = Paint()
      ..color = const Color(0xFFFBE4C4)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center + const Offset(10, -10), radius * 0.85, bgPaint);

    final mainGreen = Paint()
      ..color = AppColors.forestGreen
      ..style = PaintingStyle.fill;

    final bellyOrange = Paint()
      ..color = AppColors.warmAmber
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = AppColors.textDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.035
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final spikeOrange = Paint()
      ..color = const Color(0xFFF49F39)
      ..style = PaintingStyle.fill;

    // Draw Back Spikes / Plates
    final spikePath = Path();
    double spikeSize = size.width * 0.08;
    for (int i = 0; i < 4; i++) {
      double dx = size.width * (0.60 + i * 0.08);
      double dy = size.height * (0.20 + i * 0.12);
      spikePath.moveTo(dx, dy);
      spikePath.lineTo(dx + spikeSize, dy - spikeSize * 0.6);
      spikePath.lineTo(dx + spikeSize * 0.5, dy + spikeSize * 0.5);
    }
    canvas.drawPath(spikePath, spikeOrange);
    canvas.drawPath(spikePath, outlinePaint);

    // Main Body Path
    final bodyPath = Path();
    final w = size.width;
    final h = size.height;

    bodyPath.moveTo(w * 0.3, h * 0.85);
    bodyPath.cubicTo(
      w * 0.15,
      h * 0.80,
      w * 0.20,
      h * 0.40,
      w * 0.40,
      h * 0.20,
    );
    bodyPath.cubicTo(
      w * 0.60,
      h * 0.10,
      w * 0.75,
      h * 0.30,
      w * 0.75,
      h * 0.50,
    );
    bodyPath.cubicTo(
      w * 0.85,
      h * 0.65,
      w * 0.80,
      h * 0.85,
      w * 0.60,
      h * 0.90,
    );
    bodyPath.cubicTo(w * 0.45, h * 0.95, w * 0.35, h * 0.90, w * 0.3, h * 0.85);

    canvas.drawPath(bodyPath, mainGreen);
    canvas.drawPath(bodyPath, outlinePaint);

    // Orange Belly Oval
    final bellyPath = Path();
    bellyPath.addOval(Rect.fromLTWH(w * 0.35, h * 0.45, w * 0.30, h * 0.40));
    canvas.drawPath(bellyPath, bellyOrange);
    canvas.drawPath(bellyPath, outlinePaint);

    // Tail
    final tailPath = Path();
    tailPath.moveTo(w * 0.70, h * 0.75);
    tailPath.quadraticBezierTo(w * 0.95, h * 0.75, w * 0.90, h * 0.65);
    tailPath.quadraticBezierTo(w * 0.75, h * 0.68, w * 0.70, h * 0.70);
    canvas.drawPath(tailPath, mainGreen);
    canvas.drawPath(tailPath, outlinePaint);

    // Feet / Paws
    final footLeft = Rect.fromLTWH(w * 0.28, h * 0.80, w * 0.15, h * 0.12);
    final footRight = Rect.fromLTWH(w * 0.55, h * 0.82, w * 0.15, h * 0.12);
    canvas.drawOval(footLeft, bellyOrange);
    canvas.drawOval(footLeft, outlinePaint);
    canvas.drawOval(footRight, bellyOrange);
    canvas.drawOval(footRight, outlinePaint);

    // Unbothered Sleeping Eyes (Arch Curves)
    final eyeLeft = Path();
    eyeLeft.moveTo(w * 0.38, h * 0.32);
    eyeLeft.quadraticBezierTo(w * 0.43, h * 0.27, w * 0.48, h * 0.32);

    final eyeRight = Path();
    eyeRight.moveTo(w * 0.54, h * 0.32);
    eyeRight.quadraticBezierTo(w * 0.59, h * 0.27, w * 0.64, h * 0.32);

    canvas.drawPath(eyeLeft, outlinePaint);
    canvas.drawPath(eyeRight, outlinePaint);

    // Cheek blush
    final blush = Paint()..color = Colors.orangeAccent.withValues(alpha: 0.4);
    canvas.drawCircle(Offset(w * 0.35, h * 0.36), w * 0.04, blush);
    canvas.drawCircle(Offset(w * 0.66, h * 0.36), w * 0.04, blush);

    // Unbothered Cute Snout / Mouth Tooth
    final toothPath = Path();
    toothPath.moveTo(w * 0.52, h * 0.38);
    toothPath.lineTo(w * 0.54, h * 0.42);
    toothPath.lineTo(w * 0.56, h * 0.38);
    canvas.drawPath(toothPath, Paint()..color = Colors.white);
    canvas.drawPath(toothPath, outlinePaint);

    // Crossed Arms
    final armPath = Path();
    armPath.moveTo(w * 0.36, h * 0.55);
    armPath.quadraticBezierTo(w * 0.50, h * 0.62, w * 0.64, h * 0.55);
    canvas.drawPath(armPath, mainGreen);
    canvas.drawPath(armPath, outlinePaint);
  }

  void _drawEgg(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final eggPaint = Paint()
      ..color = const Color(0xFFE8E5D8)
      ..style = PaintingStyle.fill;
    final spotPaint = Paint()
      ..color = const Color(0xFFC7C3B0)
      ..style = PaintingStyle.fill;
    final outline = Paint()
      ..color = AppColors.textDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.035;

    final eggPath = Path();
    eggPath.moveTo(w * 0.5, h * 0.15);
    eggPath.cubicTo(w * 0.9, h * 0.4, w * 0.85, h * 0.85, w * 0.5, h * 0.88);
    eggPath.cubicTo(w * 0.15, h * 0.85, w * 0.1, h * 0.4, w * 0.5, h * 0.15);

    canvas.drawPath(eggPath, eggPaint);
    canvas.drawCircle(Offset(w * 0.4, h * 0.4), w * 0.05, spotPaint);
    canvas.drawCircle(Offset(w * 0.6, h * 0.6), w * 0.08, spotPaint);
    canvas.drawCircle(Offset(w * 0.35, h * 0.7), w * 0.06, spotPaint);
    canvas.drawPath(eggPath, outline);
  }

  void _drawHatchling(Canvas canvas, Size size) {
    _drawEgg(canvas, size);

    // Cracked shell top with cute dino head peeking out
    final w = size.width;
    final h = size.height;

    final mainGreen = Paint()..color = AppColors.forestGreen;
    final outline = Paint()
      ..color = AppColors.textDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.035;

    final head = Path();
    head.addOval(Rect.fromLTWH(w * 0.35, h * 0.10, w * 0.3, h * 0.3));
    canvas.drawPath(head, mainGreen);
    canvas.drawPath(head, outline);

    // Eyes peeking
    final eyeLeft = Path();
    eyeLeft.moveTo(w * 0.40, h * 0.22);
    eyeLeft.quadraticBezierTo(w * 0.44, h * 0.18, w * 0.48, h * 0.22);
    canvas.drawPath(eyeLeft, outline);
  }

  @override
  bool shouldRepaint(covariant MascotPainter oldDelegate) {
    return oldDelegate.stage != stage ||
        oldDelegate.isSleeping != isSleeping ||
        oldDelegate.isCrossedArms != isCrossedArms;
  }
}
