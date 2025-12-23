import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:drov/data/remote/auth_dal.dart';
import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/helper/helper_methods.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUpCtrl extends GetxController {
  final permitTerm = false.obs;
  final passwordObscure = false.obs;
  final repeatPasswordObscure = false.obs;
  final currentStep = 0.obs;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController surnameController = TextEditingController();
  final TextEditingController salonNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController =
      TextEditingController();
  final nameError = RxnString();
  final surnameError = RxnString();
  final emailError = RxnString();
  final phoneError = RxnString();
  final salonNameError = RxnString();
  final passwordError = RxnString();
  final repeatPasswordError = RxnString();
  final termError = RxnString();
  final buttonLoading = false.obs;

  bool validateStep(int step) {
    switch (step) {
      case 0: // Personal Info
        nameError.value = null;
        surnameError.value = null;
        if (nameController.text.isEmpty) {
          nameError.value = 'fillFieldError'.tr;
          return false;
        }
        if (surnameController.text.isEmpty) {
          surnameError.value = 'fillFieldError'.tr;
          return false;
        }
        return true;
      case 1: // Contact Info
        emailError.value = null;
        phoneError.value = null;
        if (emailController.text.isEmpty) {
          emailError.value = 'fillFieldError'.tr;
          return false;
        } else if (!emailAddressValidator(emailController.text)) {
          emailError.value = 'emailInvalidError'.tr;
          return false;
        }
        if (phoneController.text.isEmpty) {
          phoneError.value = 'fillFieldError'.tr;
          return false;
        }
        return true;
      case 2: // Business Info
        salonNameError.value = null;
        if (salonNameController.text.isEmpty) {
          salonNameError.value = 'fillFieldError'.tr;
          return false;
        }
        return true;
      case 3: // Password
        passwordError.value = null;
        repeatPasswordError.value = null;
        if (passwordController.text.isEmpty) {
          passwordError.value = 'fillFieldError'.tr;
          return false;
        } else if (!passwordValidator(passwordController.text)) {
          passwordError.value = 'passwordInvalidError'.tr;
          return false;
        } else if (passwordController.text != repeatPasswordController.text) {
          repeatPasswordError.value = 'repeatPasswordFieldError'.tr;
          return false;
        }
        return true;
      case 4: // Terms
        termError.value = null;
        if (!permitTerm.value) {
          termError.value = 'error';
          return false;
        }
        return true;
      default:
        return false;
    }
  }

  void nextStep() {
    if (validateStep(currentStep.value) && currentStep.value < 4) {
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  Future<void> signUp() async {
    if (buttonLoading.value || !validationPassed()) return;
    try {
      buttonLoading.value = true;
      final request = SignUpRequestDTO(
        name: nameController.text,
        surname: surnameController.text,
        phoneNumber: phoneController.text,
        salonName: salonNameController.text,
        email: emailController.text,
        password: passwordController.text,
      );
      final response = await AuthDal().signUp(request);
      if (response.success) {
        Get.toNamed(Routes.verifyCode);
      } else {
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
    } finally {
      buttonLoading.value = false;
    }
  }

  Future<bool> launchTermsUrl(String url) async {
    try {
      Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (e) {
      //debugPrint('Error launching URL: $e');
      return false;
    }
  }

  bool validationPassed() {
    nameError.value = null;
    surnameError.value = null;
    emailError.value = null;
    passwordError.value = null;
    repeatPasswordError.value = null;
    termError.value = null;
    bool isValid = true;
    if (nameController.text.isEmpty) {
      nameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (surnameController.text.isEmpty) {
      surnameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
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
    } else if (passwordController.text != repeatPasswordController.text) {
      repeatPasswordError.value = 'repeatPasswordFieldError'.tr;
      isValid = false;
    }
    if (!permitTerm.value) {
      termError.value = 'error';
      isValid = false;
    }
    return isValid;
  }
}
