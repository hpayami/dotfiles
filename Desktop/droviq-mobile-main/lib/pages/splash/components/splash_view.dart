import 'package:flutter/material.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/pages/splash/components/pulsator.dart';

class SplashView extends StatelessWidget {
  final AnimationController animationController;

  const SplashView({
    super.key,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final introductionAnimation =
        Tween<Offset>(begin: const Offset(0, 0), end: const Offset(0.0, -1.0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.2, curve: Curves.fastOutSlowIn),
      ),
    );

    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    final scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    return SlideTransition(
      position: introductionAnimation,
      child: FadeTransition(
        opacity: fadeAnimation,
        child: ScaleTransition(
          scale: scaleAnimation,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: context.backgroundDark,
            ),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Pulsator background
                  Pulsator(animation: animationController),
                  // Logo + title
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo with animation
                      Hero(
                        tag: 'splash_logo',
                        child: Container(
                          constraints: const BoxConstraints(
                            maxWidth: 200,
                            maxHeight: 200,
                          ),
                          child: Image.asset(
                            'assets/pngs/ic_launcher.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.image_not_supported,
                                size: 100,
                                color: context.yellow,
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // App name with fade animation
                      FadeTransition(
                        opacity: fadeAnimation,
                        child: Text(
                          'Drov',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: context.textPrimary,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

