import 'package:drov/pages/auth/login/login_ctrl.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends GetView<LoginCtrl> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: context.backgroundDark,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/pngs/header.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        context.backgroundDark,
                        context.backgroundDark.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Dark overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
          ),
          // Main content
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: context.h(160)),
                  // Bottom panel with Shadcn Card
                  ShadCard(
                    backgroundColor: context.backgroundDark,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(32),
                      vertical: context.h(32),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Email field
                        Obx(
                          () => ShadInput(
                            controller: controller.emailController,
                            placeholder: 'loginPageEmailHint'.tr,
                            label: 'loginPageEmailLabel'.tr,
                            errorText: controller.emailError.value,
                            keyboardType: TextInputType.emailAddress,
                            backgroundColor: context.backgroundCard,
                            borderColor: context.yellow.withValues(alpha: 0.3),
                            errorBorderColor: context.error,
                          ),
                        ),
                        SizedBox(height: context.h(16)),
                        // Password field
                        Obx(
                          () => ShadInput(
                            controller: controller.passwordController,
                            placeholder: 'loginPagePasswordHint'.tr,
                            label: 'loginPagePasswordLabel'.tr,
                            errorText: controller.passwordError.value,
                            obscureText: controller.passwordObscure.value,
                            backgroundColor: context.backgroundCard,
                            borderColor: context.yellow.withValues(alpha: 0.3),
                            errorBorderColor: context.error,
                            suffixIcon: Icon(
                              controller.passwordObscure.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: context.yellow,
                              size: 20,
                            ),
                            onSuffixIconTap: () {
                              controller.passwordObscure.value =
                                  !controller.passwordObscure.value;
                            },
                          ),
                        ),
                        SizedBox(height: context.h(24)),
                        // SIGN IN button
                        ShadButton(
                          onPressed: () {
                            controller.login();
                          },
                          width: double.infinity,
                          isLoading: controller.buttonLoading.value,
                          size: ButtonSize.lg,
                          backgroundColor: context.yellow,
                          foregroundColor: context.black,
                          child: Text(
                            'loginPageLoginButton'.tr.toUpperCase(),
                            style: TextStyle(
                              fontFamily: context.inter,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(16),
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        SizedBox(height: context.h(16)),
                        // SIGN UP button
                        ShadButton(
                          onPressed: () {
                            Get.toNamed(Routes.signup);
                          },
                          variant: ButtonVariant.outline,
                          width: double.infinity,
                          size: ButtonSize.lg,
                          backgroundColor: context.yellow,
                          foregroundColor: context.yellow,
                          child: Text(
                            'loginPageSignUpButton'.tr.toUpperCase(),
                            style: TextStyle(
                              fontFamily: context.inter,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(16),
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        SizedBox(height: context.h(16)),
                        // Forgot password
                        ShadButton(
                          onPressed: () {
                            Get.toNamed(Routes.forgetPassword);
                          },
                          variant: ButtonVariant.link,
                          child: Text(
                            '${'didYouForgetYourPassword'.tr} ?',
                            style: TextStyle(
                              fontSize: context.fs(14),
                              fontWeight: FontWeight.w400,
                              fontFamily: context.roboto,
                              color: context.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
