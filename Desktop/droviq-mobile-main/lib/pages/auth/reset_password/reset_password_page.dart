import 'package:drov/pages/auth/reset_password/reset_password_ctrl.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordPage extends GetView<ResetPasswordCtrl> {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: context.backgroundDark,
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: context.mediaQuery.size.height,
          ),
          child: IntrinsicHeight(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.w(32)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            'assets/pngs/ic_launcher.png',
                            width: context.w(140),
                            height: context.w(140),
                          ),
                        ),
                    SizedBox(height: context.h(24)),
                    // Hint text
                    Text(
                        'resetPasswordPageHint'.tr,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: context.fs(17),
                          fontWeight: FontWeight.w400,
                          fontFamily: context.roboto,
                        color: context.textSecondary,
                        ),
                      ),
                    SizedBox(height: context.h(32)),
                    // Reset Code field
                    ShadInput(
                        controller: controller.resetCodeController,
                      placeholder: 'resetPasswordCodeHint'.tr,
                      label: 'resetPasswordCodeLabel'.tr,
                      backgroundColor: context.backgroundCard,
                      borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                    SizedBox(height: context.h(16)),
                    // New Password field
                    Obx(
                      () => ShadInput(
                        controller: controller.newPasswordController,
                        placeholder: 'loginPagePasswordHint'.tr,
                        label: 'loginPagePasswordLabel'.tr,
                        errorText: controller.passwordError.value,
                        obscureText: true,
                        backgroundColor: context.backgroundCard,
                        borderColor: context.yellow.withValues(alpha: 0.3),
                        errorBorderColor: context.error,
                      ),
                    ),
                    SizedBox(height: context.h(16)),
                    // Repeat Password field
                    Obx(
                      () => ShadInput(
                        controller: controller.repeatPasswordController,
                        placeholder: 'repeatPassword'.tr,
                        label: 'repeatPassword'.tr,
                        errorText: controller.passwordError.value,
                        obscureText: true,
                        backgroundColor: context.backgroundCard,
                        borderColor: context.yellow.withValues(alpha: 0.3),
                        errorBorderColor: context.error,
                      ),
                    ),
                    SizedBox(height: context.h(24)),
                    // Reset Password button
                    ShadButton(
                        onPressed: () {
                          controller.resetPassword();
                        },
                      width: double.infinity,
                      size: ButtonSize.lg,
                      isLoading: controller.buttonLoading.value,
                      backgroundColor: context.yellow,
                      foregroundColor: context.black,
                      child: Text(
                                'resetPasswordButton'.tr,
                                style: TextStyle(
                                  fontFamily: context.inter,
                          fontWeight: FontWeight.w700,
                                  fontSize: context.fs(18),
                        ),
                      ),
                    ),
                    SizedBox(height: context.h(16)),
                    // Back button
                    ShadButton(
                        onPressed: () {
                          Get.offAllNamed(Routes.forgetPassword);
                        },
                      variant: ButtonVariant.link,
                      backgroundColor: context.yellow,
                        child: Text(
                          'backToForgetPassword'.tr,
                          style: TextStyle(
                            fontSize: context.fs(16),
                            fontWeight: FontWeight.w500,
                            fontFamily: context.inter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
