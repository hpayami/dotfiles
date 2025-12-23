import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;


class OnboardingCtrl1 extends GetxController {
  final RxString  appVersion= '1.0.0'.obs;

  @override
  void onInit() async{
    super.onInit();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }
}