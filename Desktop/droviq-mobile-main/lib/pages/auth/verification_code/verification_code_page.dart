import 'package:drov/pages/auth/verification_code/verification_code_ctrl.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../signup/signup_ctrl.dart' show SignUpCtrl;

class VerificationCodePage extends GetView<VerificationCodeCtrl> {
  const VerificationCodePage({super.key});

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
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'verifyCodePageHint'.tr,
                          style: TextStyle(
                            fontSize: context.fs(17),
                            fontWeight: FontWeight.w400,
                            fontFamily: context.roboto,
                            color: context.textSecondary,
                          ),
                        ),
                        SizedBox(height: context.h(8)),
                        Text(
                          Get.find<SignUpCtrl>().phoneController.text,
                          style: TextStyle(
                            fontSize: context.fs(18),
                            fontWeight: FontWeight.w500,
                            fontFamily: context.inter,
                            color: context.yellow,
                          ),
                        ),
                        SizedBox(height: context.h(12)),
                        // Resend button
                        Obx(
                          () => ShadButton(
                            onPressed: controller.smsIsRunning.value
                                ? null
                                : () {
                                    controller.resendSMS();
                                  },
                            variant: ButtonVariant.link,
                            backgroundColor: context.yellow,
                            child: Text(
                              controller.smsIsRunning.value
                                  ? controller.smsTimeFormatted
                                  : 'resend'.tr,
                              style: TextStyle(
                                fontSize: context.fs(18),
                                fontWeight: FontWeight.w500,
                                fontFamily: context.poppins,
                                color: controller.smsIsRunning.value
                                    ? context.textTertiary
                                    : context.yellow,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(44)),
                    // Verification Code field
                    ShadInput(
                      controller: controller.verifyCodeController,
                      placeholder: 'verifyCodePageCodeHint'.tr,
                      label: 'verifyCodePageCodeLabel'.tr,
                      keyboardType: TextInputType.number,
                      backgroundColor: context.backgroundCard,
                      borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                    SizedBox(height: context.h(24)),
                    // Verify button
                    ShadButton(
                      onPressed: () {
                        controller.verifyCode();
                      },
                      width: double.infinity,
                      size: ButtonSize.lg,
                      isLoading: controller.buttonLoading.value,
                      backgroundColor: context.yellow,
                      foregroundColor: context.black,
                      child: Text(
                        'loginPageLoginButton'.tr,
                        style: TextStyle(
                          fontFamily: context.inter,
                          fontWeight: FontWeight.w700,
                          fontSize: context.fs(18),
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
