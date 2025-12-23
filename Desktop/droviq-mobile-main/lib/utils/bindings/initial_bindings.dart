import 'package:drov/app_bootstrapper.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/utils/theme/theme_controller.dart';
import 'package:get/get.dart';
import '../../data/remote/socialMedia_dal.dart';


class InitBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);
    Get.lazyPut<ApiService>(() => ApiService(), fenix: true);

    Get.put(AppBootstrapperController(), permanent: true);
    Get.put(ThemeController(), permanent: true);

    Get.lazyPut<SocialMediaDal>(() => SocialMediaDal(), fenix: true);
  }
}
