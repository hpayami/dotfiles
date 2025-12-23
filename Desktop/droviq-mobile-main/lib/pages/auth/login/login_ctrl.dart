import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/data/remote/auth_dal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drov/utils/helper/helper_methods.dart';
import 'package:drov/utils/routes/app_pages.dart';


class LoginCtrl extends GetxController {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final emailError = RxnString();
  final passwordError = RxnString();
  final buttonLoading = false.obs;
  final passwordObscure = true.obs;


  Future<void> login() async {
    if(buttonLoading.value) return;
    try {
      buttonLoading.value = true;
      if(!validationPassed()) return;
      final request = LoginRequestDTO(
        email: emailController.text,
        password: passwordController.text,
      );
      final response = await AuthDal().login(request);
      if(response.success){
        SharedPreferenceService.setString(PreferenceKeys.TOKEN, response.data!.token!);
        SharedPreferenceService.setString(PreferenceKeys.REFRESH_TOKEN, response.data!.refreshToken!);
        Get.offAllNamed(Routes.home);
      }else{
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: 'unknownErrorMessage'.tr,
      );
    }finally {
      buttonLoading.value = false;
    }
  }

  bool validationPassed() {
    emailError.value = null;
    passwordError.value = null;
    bool isValid = true;

    if (emailController.text.isEmpty) {
      emailError.value = 'fillFieldError'.tr;
      isValid = false;
    } else if (!emailAddressValidator(emailController.text)) {
      emailError.value = 'emailInvalidError'.tr;
      isValid = false;
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = 'fillFieldError'.tr;
      isValid = false;
    } else if (!passwordValidator(passwordController.text)) {
      passwordError.value = 'passwordInvalidError'.tr;
      isValid = false;
    }

    return isValid;
  }
}