import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drov/pages/onboarding/introduction_animation/components/onboarding_view_1.dart';
import 'package:drov/pages/onboarding/introduction_animation/components/onboarding_view_2.dart';
import 'package:drov/pages/onboarding/introduction_animation/components/top_back_skip_view.dart';
import 'package:drov/pages/onboarding/introduction_animation/components/center_next_button.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';

class IntroductionAnimationScreen extends StatefulWidget {
  const IntroductionAnimationScreen({super.key});

  @override
  _IntroductionAnimationScreenState createState() =>
      _IntroductionAnimationScreenState();
}

class _IntroductionAnimationScreenState
    extends State<IntroductionAnimationScreen> with TickerProviderStateMixin {
  AnimationController? _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 8));
    _animationController?.animateTo(0.0);
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.backgroundDark,
      body: ClipRect(
        child: Stack(
          children: [
            OnboardingView1(
              animationController: _animationController!,
            ),
            OnboardingView2(
              animationController: _animationController!,
            ),
            TopBackSkipView(
              onBackClick: _onBackClick,
              onSkipClick: _onSkipClick,
              animationController: _animationController!,
            ),
            CenterNextButton(
              animationController: _animationController!,
              onNextClick: _onNextClick,
            ),
          ],
        ),
      ),
    );
  }

  void _onSkipClick() {
    _animationController?.animateTo(
      1.0,
      duration: const Duration(milliseconds: 1200),
    );
    _navigateToLogin();
  }

  void _onBackClick() {
    if (_animationController!.value >= 0 &&
        _animationController!.value <= 0.5) {
      _animationController?.animateTo(0.0);
    } else if (_animationController!.value > 0.5 &&
        _animationController!.value <= 1.0) {
      _animationController?.animateTo(0.5);
    }
  }

  void _onNextClick() {
    if (_animationController!.value >= 0 &&
        _animationController!.value <= 0.5) {
      _animationController?.animateTo(1.0);
    } else if (_animationController!.value > 0.5 &&
        _animationController!.value <= 1.0) {
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Get.offAllNamed(Routes.login);
      }
    });
  }
}

