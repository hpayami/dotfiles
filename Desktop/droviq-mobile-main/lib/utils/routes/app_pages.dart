import 'package:drov/pages/auth/login/login_page.dart';
import 'package:drov/pages/auth/signup/signup_page.dart';
import 'package:drov/pages/auth/forget_password/forget_password_page.dart';
import 'package:drov/pages/auth/reset_password/reset_password_page.dart';
import 'package:drov/pages/auth/verification_code/verification_code_page.dart';
import 'package:drov/pages/edit_profile/edit_profile_page.dart';
import 'package:drov/pages/home/home_page.dart';
import 'package:drov/pages/statistic/statistic_page.dart';
import 'package:drov/pages/splash/splash_page.dart';
import 'package:drov/pages/social_media/social_media_page.dart';
import 'package:drov/pages/gallery/gallery_page.dart';
import 'package:drov/pages/general_info/general_info_page.dart';
import 'package:drov/pages/personnel/personnel_page.dart';
import 'package:drov/pages/products/products_page.dart';
import 'package:drov/pages/survey_questions/survey_questions_page.dart';
import 'package:drov/pages/services/services_page.dart';
import 'package:drov/pages/settings/settings_page.dart';
import 'package:drov/utils/routes/middlewares.dart';
import 'package:get/get.dart';
import 'package:drov/pages/onboarding/page_1/onboarding1_page.dart';
import 'package:drov/pages/onboarding/page_2/onboarding2_page.dart';
import 'package:drov/pages/onboarding/introduction_animation/introduction_animation_screen.dart';
import 'package:drov/utils/bindings/lazy_bindings.dart';

part 'app_routes.dart';


class AppPages {
  static const initial = Routes.splash;

  static final routes = [
    //region splash
    GetPage(
      name: Routes.splash,
      page: () => const SplashPage(),
    ),
    //endregion
    //region onboarding1
    GetPage(
      name: Routes.onboarding1,
      page: () => const OnboardingPage1(),
      binding: OnboardingBindings1(),
    ),
    //endregion
    //region onboarding2
    GetPage(
      name: Routes.onboarding2,
      page: () => const OnboardingPage2(),
      binding: OnboardingBindings2(),
      transition: Transition.rightToLeftWithFade,
    ),
    //endregion
    //region introductionAnimation
    GetPage(
      name: Routes.introductionAnimation,
      page: () => const IntroductionAnimationScreen(),
      transition: Transition.fadeIn,
    ),
    //endregion
    //region login
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      binding: LoginBindings(),
    ),
    //endregion
    //region signup
    GetPage(
      name: Routes.signup,
      page: () => const SignUpPage(),
      binding: SignUpBindings(),
    ),
    //endregion
    //region verifyCode
    GetPage(
      name: Routes.verifyCode,
      page: () => const VerificationCodePage(),
      binding: VerifyCodeBindings(),
    ),
    GetPage(
      name: Routes.forgetPassword,
      page: () => const ForgetPasswordPage(),
      binding: ForgetPasswordBindings(),
    ),
    GetPage(
      name: Routes.resetPassword,
      page: () => const ResetPasswordPage(),
      binding: ResetPasswordBindings(),
    ),
    //endregion
    //region home
    GetPage(
      name: Routes.home,
      page: () => const HomePage(),
      binding: HomeBindings(),
      middlewares: [
        HomeMiddleware(),
      ],
    ),
    //endregion
    //region edit profile
    GetPage(
      name: Routes.editProfile,
      page: () => const EditProfilePage(),
      binding: EditProfileBindings(),
    ),
    //endregion
    //region statistic
    GetPage(
      name: Routes.statistic,
      page: () => const StatisticPage(),
      binding: StatisticBindings(),
    ),
    //endregion
    //region social media
    GetPage(
      name: Routes.socialMedia,
      page: () => const SocialMediaPage(),
      binding: SocialMediaBindings(),
    ),
    //endregion
    //region gallery
    GetPage(
      name: Routes.gallery,
      page: () => const GalleryPage(),
      binding: GalleryBindings(),
    ),
    //endregion
    //region general info
    GetPage(
      name: Routes.generalInfo,
      page: () => const GeneralInfoPage(),
      binding: GeneralInfoBindings(),
    ),
    //endregion
    //region personnel
    GetPage(
      name: Routes.personnel,
      page: () => const PersonnelPage(),
      binding: PersonnelBindings(),
    ),
    //endregion
    //region products
    GetPage(
      name: Routes.products,
      page: () => const ProductsPage(),
      binding: ProductsBindings(),
    ),
    //endregion
    //region survey questions
    GetPage(
      name: Routes.surveyQuestions,
      page: () => const SurveyQuestionsPage(),
      binding: SurveyQuestionsBindings(),
    ),
    //endregion
    //region services
    GetPage(
      name: Routes.services,
      page: () => const ServicesPage(),
      binding: ServicesBindings(),
    ),
    //endregion
    //region settings
    GetPage(
      name: Routes.settings,
      page: () => const SettingsPage(),
      binding: SettingsBindings(),
    ),
    //endregion
  ];
}
