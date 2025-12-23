import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';

class OnboardingView1 extends StatelessWidget {
  final AnimationController animationController;

  const OnboardingView1({
    super.key,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final firstHalfAnimation =
        Tween<Offset>(begin: const Offset(0, 1), end: const Offset(0, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.0,
          0.5,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );
    final secondHalfAnimation =
        Tween<Offset>(begin: const Offset(0, 0), end: const Offset(-1, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.5,
          1.0,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );

    final textAnimation =
        Tween<Offset>(begin: const Offset(0, 0), end: const Offset(-2, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.5,
          1.0,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );
    final imageAnimation =
        Tween<Offset>(begin: const Offset(0, 0), end: const Offset(-4, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.5,
          1.0,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );

    final titleAnimation =
        Tween<Offset>(begin: const Offset(0, -2), end: const Offset(0, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.0,
          0.5,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );

    return SlideTransition(
      position: firstHalfAnimation,
      child: SlideTransition(
        position: secondHalfAnimation,
        child: Padding(
          padding: EdgeInsets.only(bottom: context.h(100)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SlideTransition(
                position: titleAnimation,
                child: Text(
                  'onboardingPage1'.tr,
                  style: TextStyle(
                    fontSize: context.fs(26),
                    fontWeight: FontWeight.bold,
                    color: context.textPrimary,
                    fontFamily: context.poppins,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SlideTransition(
                position: textAnimation,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: context.w(64),
                    right: context.w(64),
                    top: context.h(16),
                    bottom: context.h(16),
                  ),
                  child: Text(
                    'onboardingPage1'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: context.poppins,
                      fontWeight: FontWeight.w400,
                      color: context.textSecondary,
                      fontSize: context.fs(16),
                    ),
                  ),
                ),
              ),
              SlideTransition(
                position: imageAnimation,
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: context.w(350),
                    maxHeight: context.h(250),
                  ),
                  child: SvgPicture.asset(
                    'assets/svgs/onboarding_1_illustration.svg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

