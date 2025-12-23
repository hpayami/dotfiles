import 'package:drov/data/remote/auth_dal.dart';
import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordCtrl extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final buttonLoading = false.obs;

  Future<void> sendResetEmail() async {
    if (buttonLoading.value) return;
    try {
      buttonLoading.value = true;
      final request = ForgotPasswordRequestDTO(email: emailController.text);
      final response = await AuthDal().forgotPassword(request);
      if (response.success) {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'succession'.tr,
          subTitle: response.message,
        );
        Get.toNamed(Routes.resetPassword);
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
}
