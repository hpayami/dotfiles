import 'package:drov/pages/auth/signup/signup_ctrl.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpPage extends GetView<SignUpCtrl> {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: context.backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: context.textPrimary),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.w(24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: context.h(16)),
              // Logo
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    'assets/pngs/ic_launcher.png',
                    width: context.w(100),
                    height: context.w(100),
                  ),
                ),
              ),
              SizedBox(height: context.h(32)),
              // Title
              Text(
                'SignUp'.tr,
                style: TextStyle(
                  fontFamily: context.poppins,
                  fontWeight: FontWeight.w700,
                  fontSize: context.fs(28),
                  color: context.textPrimary,
                ),
              ),
              SizedBox(height: context.h(8)),
              Text(
                'createAccountToContinue'.tr,
                style: TextStyle(
                  fontFamily: context.roboto,
                  fontSize: context.fs(14),
                  color: context.textSecondary,
                ),
              ),
              SizedBox(height: context.h(32)),
              // Stepper with Shadcn components
              Obx(
                () => Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: context.yellow,
                      onPrimary: context.black,
                    ),
                  ),
                  child: Stepper(
                    currentStep: controller.currentStep.value,
                    onStepContinue: () => controller.nextStep(),
                    onStepCancel: () => controller.previousStep(),
                    controlsBuilder: (context, details) {
                      return Padding(
                        padding: EdgeInsets.only(top: context.h(24)),
                        child: Row(
                          children: [
                            if (details.stepIndex > 0)
                              Expanded(
                                child: ShadButton(
                                  onPressed: details.onStepCancel,
                                  variant: ButtonVariant.outline,
                                  backgroundColor: context.yellow,
                                  foregroundColor: context.yellow,
                                  child: Text(
                                    'previous'.tr,
                                    style: TextStyle(
                                      fontFamily: context.poppins,
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.fs(16),
                                    ),
                                  ),
                                ),
                              ),
                            if (details.stepIndex > 0)
                              SizedBox(width: context.w(12)),
                            Expanded(
                              child: ShadButton(
                                onPressed: details.onStepContinue,
                                backgroundColor: context.yellow,
                                foregroundColor: context.black,
                                child: Text(
                                  details.stepIndex < 4
                                      ? 'next'.tr
                                      : 'SignUp'.tr,
                                  style: TextStyle(
                                    fontFamily: context.poppins,
                                    fontWeight: FontWeight.w700,
                                    fontSize: context.fs(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    steps: [
                      // Step 1: Personal Information
                      Step(
                        title: Text(
                          'signupStepPersonalInfo'.tr,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            color: context.textPrimary,
                          ),
                        ),
                        content: Column(
                          children: [
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.nameController,
                                placeholder: 'signupPageNameHint'.tr,
                                label: 'signupPageNameHeader'.tr,
                                errorText: controller.nameError.value,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                              ),
                            ),
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.surnameController,
                                placeholder: 'signupPageFamilyHint'.tr,
                                label: 'signupPageFamilyHeader'.tr,
                                errorText: controller.surnameError.value,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                              ),
                            ),
                          ],
                        ),
                        isActive: controller.currentStep.value >= 0,
                        state: controller.currentStep.value > 0
                            ? StepState.complete
                            : controller.currentStep.value == 0
                            ? StepState.indexed
                            : StepState.indexed,
                      ),
                      // Step 2: Contact Information
                      Step(
                        title: Text(
                          'signupStepContactInfo'.tr,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            color: context.textPrimary,
                          ),
                        ),
                        content: Column(
                          children: [
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.emailController,
                                placeholder: 'signupPageMailHint'.tr,
                                label: 'signupPageMailHeader'.tr,
                                errorText: controller.emailError.value,
                                keyboardType: TextInputType.emailAddress,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                              ),
                            ),
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.phoneController,
                                placeholder: 'signupPagePhoneHint'.tr,
                                label: 'signupPagePhoneHeader'.tr,
                                errorText: controller.phoneError.value,
                                maxLength: 13,
                                keyboardType: TextInputType.phone,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                              ),
                            ),
                          ],
                        ),
                        isActive: controller.currentStep.value >= 1,
                        state: controller.currentStep.value > 1
                            ? StepState.complete
                            : controller.currentStep.value == 1
                            ? StepState.indexed
                            : StepState.indexed,
                      ),
                      // Step 3: Business Information
                      Step(
                        title: Text(
                          'signupStepBusinessInfo'.tr,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            color: context.textPrimary,
                          ),
                        ),
                        content: Column(
                          children: [
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.salonNameController,
                                placeholder: 'signupPageSalonHint'.tr,
                                label: 'signupPageSalonHeader'.tr,
                                errorText: controller.salonNameError.value,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                              ),
                            ),
                          ],
                        ),
                        isActive: controller.currentStep.value >= 2,
                        state: controller.currentStep.value > 2
                            ? StepState.complete
                            : controller.currentStep.value == 2
                            ? StepState.indexed
                            : StepState.indexed,
                      ),
                      // Step 4: Password
                      Step(
                        title: Text(
                          'signupStepPassword'.tr,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            color: context.textPrimary,
                          ),
                        ),
                        content: Column(
                          children: [
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.passwordController,
                                placeholder: 'signupPagePasswordHint'.tr,
                                label: 'signupPagePasswordHeader'.tr,
                                errorText: controller.passwordError.value,
                                obscureText: controller.passwordObscure.value,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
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
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => ShadInput(
                                controller: controller.repeatPasswordController,
                                placeholder: 'signupPageRepeatPasswordHint'.tr,
                                label: 'signupPageRepeatPasswordHeader'.tr,
                                errorText: controller.repeatPasswordError.value,
                                obscureText:
                                    controller.repeatPasswordObscure.value,
                                backgroundColor: context.backgroundCard,
                                borderColor: context.yellow.withValues(
                                  alpha: 0.3,
                                ),
                                errorBorderColor: context.error,
                                suffixIcon: Icon(
                                  controller.repeatPasswordObscure.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: context.yellow,
                                  size: 20,
                                ),
                                onSuffixIconTap: () {
                                  controller.repeatPasswordObscure.value =
                                      !controller.repeatPasswordObscure.value;
                                },
                              ),
                            ),
                          ],
                        ),
                        isActive: controller.currentStep.value >= 3,
                        state: controller.currentStep.value > 3
                            ? StepState.complete
                            : controller.currentStep.value == 3
                            ? StepState.indexed
                            : StepState.indexed,
                      ),
                      // Step 5: Terms & Conditions
                      Step(
                        title: Text(
                          'signupStepTerms'.tr,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            color: context.textPrimary,
                          ),
                        ),
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: context.h(16)),
                            Obx(
                              () => Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      controller.permitTerm.value =
                                          !controller.permitTerm.value;
                                      if (controller.permitTerm.value) {
                                        controller.termError.value = null;
                                      }
                                    },
                                    child: Container(
                                      width: context.w(24),
                                      height: context.w(24),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color:
                                              controller.termError.value != null
                                              ? context.error
                                              : context.yellow,
                                          width: 2,
                                        ),
                                      ),
                                      child: controller.permitTerm.value
                                          ? Container(
                                              margin: EdgeInsets.all(
                                                context.w(4),
                                              ),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: context.yellow,
                                              ),
                                            )
                                          : Container(),
                                    ),
                                  ),
                                  SizedBox(width: context.w(12)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'websiteAndServiceTerms'.tr,
                                          style: TextStyle(
                                            fontFamily: context.poppins,
                                            fontWeight: FontWeight.w500,
                                            fontSize: context.fs(14),
                                            color:
                                                controller.termError.value !=
                                                    null
                                                ? context.error
                                                : context.textPrimary,
                                          ),
                                        ),
                                        SizedBox(height: context.h(4)),
                                        ShadButton(
                                          onPressed: () {
                                            controller.launchTermsUrl(
                                              'https://fakeit.receivefreesms.co.uk/terms-of-service',
                                            );
                                          },
                                          variant: ButtonVariant.link,
                                          backgroundColor: context.yellow,
                                          child: Text(
                                            'signupPageTermsReadMore'.tr,
                                            style: TextStyle(
                                              fontSize: context.fs(14),
                                              fontWeight: FontWeight.w600,
                                              fontFamily: context.poppins,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: context.h(24)),
                            Obx(
                              () => ShadButton(
                                onPressed: controller.buttonLoading.value
                                    ? null
                                    : () {
                                        if (controller.validateStep(4)) {
                                          controller.signUp();
                                        }
                                      },
                                width: double.infinity,
                                size: ButtonSize.lg,
                                isLoading: controller.buttonLoading.value,
                                backgroundColor: context.yellow,
                                foregroundColor: context.black,
                                child: Text(
                                  'SignUp'.tr,
                                  style: TextStyle(
                                    fontFamily: context.poppins,
                                    fontWeight: FontWeight.w700,
                                    fontSize: context.fs(18),
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        isActive: controller.currentStep.value >= 4,
                        state: StepState.indexed,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: context.h(24)),
              // Login button
              Center(
                child: ShadButton(
                  onPressed: () {
                    Get.offAllNamed(Routes.login);
                  },
                  variant: ButtonVariant.link,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'alreadyHaveAccount'.tr,
                        style: TextStyle(
                          fontFamily: context.roboto,
                          fontWeight: FontWeight.w400,
                          fontSize: context.fs(14),
                          color: context.textSecondary,
                        ),
                      ),
                      Text(
                        ' Login'.tr,
                        style: TextStyle(
                          fontFamily: context.poppins,
                          fontWeight: FontWeight.w600,
                          fontSize: context.fs(14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: context.h(32)),
            ],
          ),
        ),
      ),
    );
  }
}
