import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;


class OnboardingCtrl2 extends GetxController {
  final RxString  appVersion= '1.0.0'.obs;

  @override
  void onInit() async{
    super.onInit();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  void onboardingPassed(){
    SharedPreferenceService.setBool(PreferenceKeys.ONBOARDING_PASSED, true);
    Get.toNamed(Routes.home);
  }
}