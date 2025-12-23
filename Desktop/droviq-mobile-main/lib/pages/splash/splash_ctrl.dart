import 'dart:async';
import 'package:get/get.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/local/preference_keys.dart';

class SplashCtrl extends GetxController {
  Timer? _timer;

  @override
  void onReady() {
    super.onReady();
    _startNavigation();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startNavigation() {
    _timer = Timer(const Duration(seconds: 2), () {
      _navigateToNextPage();
    });
  }

  Future<void> _navigateToNextPage() async {
    try {
      // Ensure SharedPreferences is initialized
      await SharedPreferenceService().ensureInitialized();

      // Check if user needs onboarding
      final isOnboardingCompleted = SharedPreferenceService.getBool(
        PreferenceKeys.ONBOARDING_PASSED,
        defaultValue: false,
      ) ?? false;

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

      // Navigate to the next page
      Get.offAllNamed(nextRoute);
    } catch (e) {
      print('Splash: Error during navigation: $e');
      // Fallback to login if there's an error
      Get.offAllNamed(Routes.login);
    }
  }
}

