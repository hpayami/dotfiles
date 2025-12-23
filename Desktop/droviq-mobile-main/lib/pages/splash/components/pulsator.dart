import 'package:flutter/material.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';

class Pulsator extends StatelessWidget {
  final Animation<double> animation;
  final double size;

  const Pulsator({
    super.key,
    required this.animation,
    this.size = 220,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: List.generate(3, (index) {
              final t = (animation.value + index * 0.33) % 1.0;
              final scale = 0.6 + t * 1.0;
              final opacity = (1.0 - t).clamp(0.0, 1.0);

              return Transform.scale(
                scale: scale,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.yellow.withValues(alpha: 0.08 * opacity),
                    border: Border.all(
                      color: context.yellow.withValues(alpha: 0.4 * opacity),
                      width: 2,
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}


