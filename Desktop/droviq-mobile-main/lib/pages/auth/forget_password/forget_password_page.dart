import 'package:drov/pages/auth/forget_password/forget_password_ctrl.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordPage extends GetView<ForgetPasswordCtrl> {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: context.backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: context.textPrimary,
            size: context.w(20),
          ),
          onPressed: () => Get.back(),
        ),
      ),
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
                  const Spacer(),
                  // Bottom panel with Shadcn Card
                  ShadCard(
                    backgroundColor: context.backgroundDark,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(32),
                      vertical: context.h(32),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(context.w(12)),
                              decoration: BoxDecoration(
                                color: context.yellow.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.lock_reset,
                                color: context.yellow,
                                size: context.w(28),
                              ),
                            ),
                            SizedBox(width: context.w(16)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'didYouForgetYourPassword'.tr
                                        .replaceAll('?', '')
                                        .trim(),
                                    style: TextStyle(
                                      fontFamily: context.poppins,
                                      color: context.textPrimary,
                                      fontWeight: FontWeight.w800,
                                      fontSize: context.fs(28),
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  SizedBox(height: context.h(4)),
                                  Text(
                                    'forgetPasswordPageHint'.tr,
                                    style: TextStyle(
                                      fontFamily: context.roboto,
                                      color: context.textSecondary,
                                      fontSize: context.fs(14),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                          ),
                        ),
                      ],
                    ),
                        SizedBox(height: context.h(32)),
                        // Email field
                        ShadInput(
                        controller: controller.emailController,
                          placeholder: 'loginPageEmailHint'.tr,
                          label: 'loginPageEmailLabel'.tr,
                          keyboardType: TextInputType.emailAddress,
                          backgroundColor: context.backgroundCard,
                          borderColor: context.yellow.withValues(alpha: 0.3),
                        ),
                        SizedBox(height: context.h(24)),
                        // Send button
                        ShadButton(
                        onPressed: () {
                          controller.sendResetEmail();
                        },
                          width: double.infinity,
                          size: ButtonSize.lg,
                          isLoading: controller.buttonLoading.value,
                          backgroundColor: context.yellow,
                          foregroundColor: context.black,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.send_rounded,
                                color: context.black,
                                size: context.w(20),
                              ),
                              SizedBox(width: context.w(8)),
                              Text(
                                'send'.tr,
                                style: TextStyle(
                                  fontFamily: context.poppins,
                                  fontWeight: FontWeight.w700,
                                  fontSize: context.fs(18),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.h(16)),
                        // Back to login
                        Center(
                          child: ShadButton(
                            onPressed: () {
                              Get.back();
                            },
                            variant: ButtonVariant.link,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  color: context.yellow,
                                  size: context.w(16),
                        ),
                                SizedBox(width: context.w(4)),
                                Text(
                                  'Geri',
                                  style: TextStyle(
                                    fontFamily: context.poppins,
                                    color: context.yellow,
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.fs(16),
                      ),
                    ),
                  ],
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
