import 'package:drov/data/remote/auth_dal.dart';
import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordCtrl extends GetxController {
  final TextEditingController resetCodeController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController repeatPasswordController = TextEditingController();
  final buttonLoading = false.obs;
  final passwordError = RxnString();

  Future<void> resetPassword() async {
    if (buttonLoading.value) return;
    if (!_validatePasswords()) return;
    try {
      buttonLoading.value = true;
      final request = ResetPasswordRequestDTO(
        resetHash: resetCodeController.text,
        newPassword: newPasswordController.text,
      );
      final response = await AuthDal().resetPassword(request);
      if (response.success) {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'succession'.tr,
          subTitle: response.message,
        );
        Get.offAllNamed(Routes.login);
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
        );
      }
    } catch (e) {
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

  bool _validatePasswords() {
    passwordError.value = null;
    if (newPasswordController.text.isEmpty || repeatPasswordController.text.isEmpty) {
      passwordError.value = 'fillFieldError'.tr;
      return false;
    }
    if (newPasswordController.text != repeatPasswordController.text) {
      passwordError.value = 'repeatPasswordFieldError'.tr;
      return false;
    }
    return true;
  }
}
