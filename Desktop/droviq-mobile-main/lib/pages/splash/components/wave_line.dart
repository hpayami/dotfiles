import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';

class WaveLine extends StatelessWidget {
  final Animation<double> animation;

  const WaveLine({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _WavePainter(
            progress: animation.value,
            color: context.yellow.withValues(alpha: 0.7),
          ),
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  final double progress;
  final Color color;

  _WavePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // تعداد موج‌ها
    const waveCount = 20;

    for (int i = 0; i < waveCount; i++) {
      // هر موج کمی کم‌رنگ‌تر و نازک‌تر از موج قبلی
      final t = i / (waveCount - 1);
      final amplitude =
          size.height * (0.15 + 0.25 * (1 - t)); // موج‌های نزدیک‌تر بزرگ‌تر
      final baseY = size.height * (0.3 + 0.4 * t); // توزیع عمودی موج‌ها
      final waveLength = size.width / (1.0 + 0.5 * t);
      final phase = (progress * 2 * math.pi) + (t * math.pi);

      final paint = basePaint
        ..color = color.withValues(alpha: 0.2 + 0.5 * (1 - t))
        ..strokeWidth = 1.5 + (1 - t);

      final path = Path();

      for (double x = 0; x <= size.width; x += 2) {
        final y =
            baseY +
            amplitude * math.sin((2 * math.pi / waveLength) * x + phase);
        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
