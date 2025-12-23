import 'package:flutter/material.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';

class LoadingIndicator extends StatelessWidget {
  final AnimationController animationController;

  const LoadingIndicator({
    super.key,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.3, 0.5, curve: Curves.easeIn),
      ),
    );

    return FadeTransition(
      opacity: fadeAnimation,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(context.yellow),
          strokeWidth: 3,
        ),
      ),
    );
  }
}

