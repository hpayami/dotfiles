import 'package:drov/pages/auth/login/login_ctrl.dart';
import 'package:drov/pages/auth/signup/signup_ctrl.dart';
import 'package:drov/pages/auth/forget_password/forget_password_ctrl.dart';
import 'package:drov/pages/auth/reset_password/reset_password_ctrl.dart';
import 'package:drov/pages/auth/verification_code/verification_code_ctrl.dart';
import 'package:drov/pages/edit_profile/edit_profile_ctrl.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/statistic/statistic_ctrl.dart';
import 'package:get/get.dart';
import 'package:drov/pages/onboarding/page_1/onboarding1_ctrl.dart';
import 'package:drov/pages/onboarding/page_2/onboarding2_ctrl.dart';
import 'package:drov/pages/splash/splash_ctrl.dart';

import '../../pages/social_media/social_media_ctrl.dart';
import '../../pages/gallery/gallery_ctrl.dart';
import '../../pages/general_info/general_info_ctrl.dart';
import '../../pages/personnel/personnel_ctrl.dart';
import '../../pages/products/products_ctrl.dart';
import '../../pages/survey_questions/survey_questions_ctrl.dart';
import '../../pages/services/services_ctrl.dart';
import '../../pages/settings/settings_ctrl.dart';

class OnboardingBindings1 extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> OnboardingCtrl1());
  }
}

class OnboardingBindings2 extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> OnboardingCtrl2());
  }
}

class LoginBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> LoginCtrl());
  }
}

class SignUpBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> SignUpCtrl());
  }
}

class ForgetPasswordBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ForgetPasswordCtrl>(ForgetPasswordCtrl(), permanent: false);
  }
}

class ResetPasswordBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ResetPasswordCtrl>(ResetPasswordCtrl(), permanent: false);
  }
}

class VerifyCodeBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<VerificationCodeCtrl>(VerificationCodeCtrl(), permanent: false);
  }
}

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeCtrl());
    Get.lazyPut(() => SocialMediaCtrl());
  }
}

class EditProfileBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<EditProfileCtrl>(EditProfileCtrl(), permanent: false);
  }
}

class StatisticBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<StatisticCtrl>(StatisticCtrl(), permanent: false);
  }
}

class SplashBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashCtrl());
  }
}

class SocialMediaBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<SocialMediaCtrl>(SocialMediaCtrl(), permanent: false);
  }
}

class GalleryBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<GalleryCtrl>(GalleryCtrl(), permanent: false);
  }
}

class GeneralInfoBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<GeneralInfoCtrl>(GeneralInfoCtrl(), permanent: false);
  }
}

class PersonnelBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<PersonnelCtrl>(PersonnelCtrl(), permanent: false);
  }
}

class ProductsBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ProductsCtrl>(ProductsCtrl(), permanent: false);
  }
}

class SurveyQuestionsBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<SurveyQuestionsCtrl>(SurveyQuestionsCtrl(), permanent: false);
  }
}

class ServicesBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ServicesCtrl>(ServicesCtrl(), permanent: false);
  }
}

class SettingsBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<SettingsCtrl>(SettingsCtrl(), permanent: false);
  }
}
