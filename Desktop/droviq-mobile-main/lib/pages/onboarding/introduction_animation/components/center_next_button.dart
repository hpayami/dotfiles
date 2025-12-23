import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';

class CenterNextButton extends StatelessWidget {
  final AnimationController animationController;
  final VoidCallback onNextClick;

  const CenterNextButton({
    super.key,
    required this.animationController,
    required this.onNextClick,
  });

  @override
  Widget build(BuildContext context) {
    final topMoveAnimation =
        Tween<Offset>(begin: const Offset(0, 5), end: const Offset(0, 0))
            .animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.0,
          0.2,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );
    final signUpMoveAnimation =
        Tween<double>(begin: 0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(
          0.6,
          1.0,
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom: 16 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SlideTransition(
            position: topMoveAnimation,
            child: AnimatedBuilder(
              animation: animationController,
              builder: (context, child) => AnimatedOpacity(
                opacity: animationController.value >= 0.2 &&
                        animationController.value <= 0.6
                    ? 1
                    : 0,
                duration: const Duration(milliseconds: 480),
                child: _pageView(context),
              ),
            ),
          ),
          SlideTransition(
            position: topMoveAnimation,
            child: AnimatedBuilder(
              animation: animationController,
              builder: (context, child) => Padding(
                padding: EdgeInsets.only(
                  bottom: 38 - (38 * signUpMoveAnimation.value),
                ),
                child: Container(
                  height: context.h(58),
                  width: context.w(58) + (200 * signUpMoveAnimation.value),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      8 + 32 * (1 - signUpMoveAnimation.value),
                    ),
                    color: context.yellow,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 480),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: animation,
                          child: child,
                        ),
                      );
                    },
                    child: signUpMoveAnimation.value > 0.7
                        ? InkWell(
                            key: const ValueKey('Get Started button'),
                            onTap: onNextClick,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: context.w(16.0),
                                right: context.w(16.0),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'onboardingPageStart'.tr,
                                    style: TextStyle(
                                      color: context.black,
                                      fontSize: context.fs(18),
                                      fontWeight: FontWeight.w500,
                                      fontFamily: context.poppins,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    color: context.black,
                                  ),
                                ],
                              ),
                            ),
                          )
                        : InkWell(
                            key: const ValueKey('next button'),
                            onTap: onNextClick,
                            child: Padding(
                              padding: EdgeInsets.all(context.w(16.0)),
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: context.black,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pageView(BuildContext context) {
    int selectedIndex = 0;

    if (animationController.value >= 0.7) {
      selectedIndex = 1;
    } else if (animationController.value >= 0.3) {
      selectedIndex = 0;
    }

    return Padding(
      padding: EdgeInsets.only(bottom: context.h(16)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 2; i++)
            Padding(
              padding: EdgeInsets.all(context.w(4)),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 480),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(context.w(32)),
                  color: selectedIndex == i
                      ? context.yellow
                      : context.textSecondary.withOpacity(0.3),
                ),
                width: context.w(10),
                height: context.h(10),
              ),
            )
        ],
      ),
    );
  }
}

