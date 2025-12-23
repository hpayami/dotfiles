import 'dart:async';

import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/remote/auth_dal.dart';
import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/pages/auth/signup/signup_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class VerificationCodeCtrl extends GetxController {
  final TextEditingController verifyCodeController = TextEditingController();
  final RxInt smsSeconds = 120.obs;
  final RxBool smsIsRunning = false.obs;
  Timer? _smsTimer;
  final buttonLoading = false.obs;


  @override
  void onInit() {
    super.onInit();
    sendSMS();
    startSMSTimer();
  }

  String get smsTimeFormatted {
    int minutes = smsSeconds.value ~/ 60;
    int remainingSeconds = smsSeconds.value % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void startSMSTimer() {
    if (!smsIsRunning.value) {
      smsIsRunning.value = true;
      _smsTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (smsSeconds.value > 0) {
          smsSeconds.value--;
        } else {
          stopSMSTimer();
        }
      });
    }
  }
  void stopSMSTimer() {
    _smsTimer?.cancel();
    smsIsRunning.value = false;
  }
  void resetSMSTimer() {
    stopSMSTimer();
    smsSeconds.value = 120;
    smsIsRunning.value = false;
    startSMSTimer();
  }

  Future<void> sendSMS() async {
    final response = await AuthDal().sendVerificationCode(email: Get.find<SignUpCtrl>().emailController.text);
    if(!response.success){
      await AuthDal().sendVerificationCode(email: Get.find<SignUpCtrl>().emailController.text);
    }
  }
  Future<void> resendSMS() async {
    if(smsIsRunning.value) return;
    final response = await AuthDal().sendVerificationCode(email: Get.find<SignUpCtrl>().emailController.text);
    if(response.success){
      resetSMSTimer();
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.success,
        title: 'succession'.tr,
        subTitle: response.message,
      );
    }else{
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'failure'.tr,
        subTitle: response.message,
      );
    }
  }

  Future<void> verifyCode() async {
    if (buttonLoading.value) return;
    try {
      buttonLoading.value = true;
      final request = VerifyCodeRequestDTO(
        email: Get.find<SignUpCtrl>().emailController.text,
        verifyCode: verifyCodeController.text,
      );
      final response = await AuthDal().verifyCode(request);
      if (response.success) {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'succession'.tr,
          subTitle: response.message,
        );
        await login();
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
  Future<void> login() async {
    try {
      final request = LoginRequestDTO(
        email: Get.find<SignUpCtrl>().emailController.text,
        password: Get.find<SignUpCtrl>().passwordController.text,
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

  @override
  void onClose() {
    _smsTimer?.cancel();
    super.onClose();
  }
}
