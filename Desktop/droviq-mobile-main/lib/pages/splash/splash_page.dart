import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/pages/splash/components/splash_view.dart';
import 'package:drov/pages/splash/components/loading_indicator.dart';
import 'package:drov/pages/splash/components/wave_line.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _animationController.forward();
    _navigateToNextPage();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _navigateToNextPage() async {
    // Wait for at least 3 seconds to show splash screen with animation
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    try {
      // Ensure SharedPreferences is initialized
      await SharedPreferenceService().ensureInitialized();

      // Check if user needs onboarding
      final isOnboardingCompleted =
          SharedPreferenceService.getBool(
            PreferenceKeys.ONBOARDING_PASSED,
            defaultValue: false,
          ) ??
          false;

      // Check if user is logged in
      final token = SharedPreferenceService.getString(PreferenceKeys.TOKEN);

      print('Splash: isOnboardingCompleted = $isOnboardingCompleted');
      print('Splash: token = ${token != null ? "exists" : "null"}');

      String nextRoute;
      if (!isOnboardingCompleted) {
        nextRoute = Routes.onboarding1;
        print('Splash: Navigating to onboarding1');
      } else if (token == null || token.isEmpty) {
        nextRoute = Routes.login;
        print('Splash: Navigating to login');
      } else {
        nextRoute = Routes.home;
        print('Splash: Navigating to home');
      }

      if (mounted) {
        // Animate out before navigation
        await _animationController.animateTo(
          1.0,
          duration: const Duration(milliseconds: 500),
        );
        if (mounted) {
          // Navigate to the next page
          Get.offAllNamed(nextRoute);
        }
      }
    } catch (e) {
      print('Splash: Error during navigation: $e');
      if (mounted) {
        // Fallback to login if there's an error
        Get.offAllNamed(Routes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.backgroundDark,
      body: Stack(
        children: [
          SplashView(animationController: _animationController),
          // موج انیمیشنی روی کل صفحه
          Positioned.fill(
            child: IgnorePointer(
              child: WaveLine(animation: _animationController),
            ),
          ),
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: LoadingIndicator(animationController: _animationController),
          ),
        ],
      ),
    );
  }
}
