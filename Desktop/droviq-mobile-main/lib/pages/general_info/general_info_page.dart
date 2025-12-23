import 'package:drov/models/payment_info_models.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/helper/helper_methods.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'general_info_ctrl.dart';
import 'package:get/get.dart';

class GeneralInfoPage extends GetView<GeneralInfoCtrl> {
  const GeneralInfoPage({super.key});

  Future<dynamic> _showAddPaymentModal(BuildContext context) {
    controller.clearAddPaymentFields();
    return showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      enableDrag: true,
      showDragHandle: true,
      isDismissible: true,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height - context.h(128),
      ),
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            top: context.h(12),
            left: context.w(24),
            right: context.w(24),
            bottom: context.h(32),
          ),
          child: Obx(
            () => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'addPaymentModalTitle'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                    height: 1.70,
                  ),
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalFullNameHeader'.tr,
                  controller: controller.fullNameCtrl,
                  errorText: controller.fullNameError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalIBankHeader'.tr,
                  controller: controller.ibanNumberCtrl,
                  errorText: controller.ibanError.value,
                  inputFormatters: [IbanInputFormatter()],
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalBankNameHeader'.tr,
                  controller: controller.bankNameCtrl,
                  errorText: controller.bankNameError.value,
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addPaymentModalButtonText'.tr,
                  onPressed: () => controller.addPayment(),
                  isLoading: controller.isButtonLoading.value,
                  backgroundColor: context.yellow,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> _showEditPaymentModal(
    BuildContext context,
    PaymentInformationDto payment,
  ) {
    controller.clearAddPaymentFields();
    controller.fullNameCtrl.text = payment.fullName ?? '';
    controller.ibanNumberCtrl.text = payment.ibanNumber ?? '';
    controller.bankNameCtrl.text = payment.bankName ?? '';
    return showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      enableDrag: true,
      showDragHandle: true,
      isDismissible: true,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height - context.h(128),
      ),
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            top: context.h(12),
            left: context.w(24),
            right: context.w(24),
            bottom: context.h(32),
          ),
          child: Obx(
            () => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'editPaymentModalTitle'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                    height: 1.70,
                  ),
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalFullNameHeader'.tr,
                  controller: controller.fullNameCtrl,
                  errorText: controller.fullNameError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalIBankHeader'.tr,
                  controller: controller.ibanNumberCtrl,
                  errorText: controller.ibanError.value,
                  inputFormatters: [IbanInputFormatter()],
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addPaymentModalBankNameHeader'.tr,
                  controller: controller.bankNameCtrl,
                  errorText: controller.bankNameError.value,
                ),
                SizedBox(height: context.h(32)),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalButton(
                        context,
                        text: 'editPaymentModalDeleteButtonText'.tr,
                        onPressed: () => controller.deletePayment(payment.id),
                        isLoading: controller.isDeleteButtonLoading.value,
                        backgroundColor: context.error,
                        textColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: context.w(12)),
                    Expanded(
                      child: _buildModalButton(
                        context,
                        text: 'editPaymentModalEditButtonText'.tr,
                        onPressed: () => controller.editPayment(payment.id),
                        isLoading: controller.isButtonLoading.value,
                        backgroundColor: context.yellow,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModalInputField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    String? errorText,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.black,
            fontSize: context.fs(16),
            fontFamily: context.inter,
            fontWeight: FontWeight.w600,
            height: 1.70,
          ),
        ),
        SizedBox(height: context.h(8)),
        Container(
          width: double.infinity,
          height: context.h(48),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: errorText != null
                ? Border.all(color: context.error, width: 1)
                : null,
          ),
          child: TextField(
            controller: controller,
            inputFormatters: inputFormatters,
            style: TextStyle(
              color: Colors.black,
              fontSize: context.fs(16),
              fontFamily: context.inter,
              fontWeight: FontWeight.w400,
              height: 1.70,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: context.w(16),
                vertical: context.h(11),
              ),
              border: InputBorder.none,
              errorText: errorText,
              errorStyle: TextStyle(
                color: context.error,
                fontSize: context.fs(12),
              ),
            ),
          ),
        ),
        if (errorText != null) SizedBox(height: context.h(4)),
      ],
    );
  }

  Widget _buildModalButton(
    BuildContext context, {
    required String text,
    required VoidCallback onPressed,
    required bool isLoading,
    required Color backgroundColor,
    Color? textColor,
  }) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: context.h(56),
        decoration: BoxDecoration(
          color: isLoading ? const Color(0xFFF2F2F2) : backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: textColor ?? const Color(0xFFB4B4B4),
                  ),
                )
              : Text(
                  text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isLoading
                        ? const Color(0xFFB4B4B4)
                        : (textColor ?? Colors.white),
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                    height: 1.70,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(
    BuildContext context, {
    required String label,
    required String value,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.black,
            fontSize: context.fs(16),
            fontFamily: context.inter,
            fontWeight: FontWeight.w600,
            height: 1.70,
          ),
        ),
        SizedBox(height: context.h(8)),
        Container(
          width: double.infinity,
          height: context.h(48),
          padding: EdgeInsets.symmetric(
            horizontal: context.w(16),
            vertical: context.h(11),
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: context.yellow, size: context.w(20)),
                SizedBox(width: context.w(12)),
              ],
              Expanded(
                child: Text(
                  value.isEmpty ? '-' : value,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w400,
                    height: 1.70,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: context.h(16),
            ),
            decoration: BoxDecoration(color: context.yellow),
            child: Stack(
              children: [
                Positioned(
                  left: context.w(16),
                  top: context.h(16),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Get.back(),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: context.h(16)),
                    child: Text(
                      'GENEL BiLGiLER'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.fs(16),
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w500,
                        height: 1.70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: context.w(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: context.h(24)),
                  // Contact Information Section
                  _buildSectionHeader(
                    context,
                    title: 'infoPageContactInformationHeader'.tr,
                    icon: Icons.contact_mail,
                    onEdit: () {
                      Get.toNamed(
                        Routes.editProfile,
                        arguments: {'justEdit': 'generalInfo'},
                      );
                    },
                    onShare: () {
                      ContactShareService.shareContact(
                        name:
                            '${controller.homeCtrl.userProfile.value?.name ?? ''} ${controller.homeCtrl.userProfile.value?.surname ?? ''}',
                        phone:
                            controller
                                .homeCtrl
                                .userProfile
                                .value
                                ?.phoneNumber ??
                            '',
                        email:
                            controller.homeCtrl.userProfile.value?.email ?? '',
                      );
                    },
                  ),
                  SizedBox(height: context.h(16)),
                  _buildReadOnlyField(
                    context,
                    label: 'infoPageFullNameTitle'.tr,
                    value:
                        '${controller.homeCtrl.userProfile.value?.name ?? ''} ${controller.homeCtrl.userProfile.value?.surname ?? ''}',
                    icon: Icons.person,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'infoPageEmailTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.email ?? '',
                    icon: Icons.email,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'infoPagePhoneTitle'.tr,
                    value:
                        controller.homeCtrl.userProfile.value?.phoneNumber ??
                        '',
                    icon: Icons.phone,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'infoPageWiFiPassTitle'.tr,
                    value:
                        controller.homeCtrl.userProfile.value?.wifiPass ?? '',
                    icon: Icons.wifi,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'infoPageAddressTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.adress ?? '',
                    icon: Icons.location_on,
                  ),
                  SizedBox(height: context.h(40)),
                  // Payment Information Section
                  _buildSectionHeader(
                    context,
                    title: 'infoPagePaymentInformationHeader'.tr,
                    icon: Icons.payment,
                    onAdd: () => _showAddPaymentModal(context),
                  ),
                  SizedBox(height: context.h(16)),
                  Obx(() {
                    if (controller.allPayments.isEmpty) {
                      return Container(
                        padding: EdgeInsets.all(context.w(32)),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F8F8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            LottieHelper.emptyAnimation(size: 120),
                            SizedBox(height: context.h(16)),
                            Text(
                              'empty.payment'.tr,
                              style: TextStyle(
                                fontFamily: context.poppins,
                                color: context.textSecondary,
                                fontSize: context.fs(14),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return Column(
                      children: controller.allPayments.map((payment) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: context.h(12)),
                          child: GestureDetector(
                            onTap: () =>
                                _showEditPaymentModal(context, payment),
                            child: Container(
                              padding: EdgeInsets.all(context.w(16)),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F8F8),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: context.yellow.withValues(alpha: 0.3),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: context.w(48),
                                    height: context.w(48),
                                    decoration: BoxDecoration(
                                      color: context.yellow.withValues(
                                        alpha: 0.2,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      Icons.credit_card,
                                      color: context.yellow,
                                      size: context.w(24),
                                    ),
                                  ),
                                  SizedBox(width: context.w(16)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          payment.fullName ?? '',
                                          style: TextStyle(
                                            fontFamily: context.poppins,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                            fontSize: context.fs(16),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: context.h(4)),
                                        Text(
                                          payment.ibanNumber ?? '',
                                          style: TextStyle(
                                            fontFamily: context.roboto,
                                            color: context.textSecondary,
                                            fontWeight: FontWeight.w400,
                                            fontSize: context.fs(14),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right,
                                    color: context.textSecondary,
                                    size: context.w(24),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }),
                  SizedBox(height: context.h(40)),
                  // Working Hours Section
                  _buildSectionHeader(
                    context,
                    title: 'hoursPageHoursHeader'.tr,
                    icon: Icons.access_time,
                    onEdit: () {
                      Get.toNamed(
                        Routes.editProfile,
                        arguments: {'justEdit': 'hours'},
                      );
                    },
                  ),
                  SizedBox(height: context.h(16)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageMondayTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.monday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageTuesdayTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.tuesday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageWednesdayTitle'.tr,
                    value:
                        controller.homeCtrl.userProfile.value?.wednesday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageThursdayTitle'.tr,
                    value:
                        controller.homeCtrl.userProfile.value?.thursday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageFridayTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.friday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageSaturdayTitle'.tr,
                    value:
                        controller.homeCtrl.userProfile.value?.saturday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(24)),
                  _buildReadOnlyField(
                    context,
                    label: 'hoursPageSundayTitle'.tr,
                    value: controller.homeCtrl.userProfile.value?.sunday ?? '',
                    icon: Icons.schedule,
                  ),
                  SizedBox(height: context.h(40)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required IconData icon,
    VoidCallback? onEdit,
    VoidCallback? onShare,
    VoidCallback? onAdd,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: context.w(40),
              height: context.w(40),
              decoration: BoxDecoration(
                color: context.yellow.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: context.yellow, size: context.w(24)),
            ),
            SizedBox(width: context.w(12)),
            Text(
              title,
              style: TextStyle(
                fontFamily: context.poppins,
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: context.fs(20),
              ),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onAdd != null)
              GestureDetector(
                onTap: onAdd,
                child: Container(
                  width: context.w(40),
                  height: context.w(40),
                  decoration: BoxDecoration(
                    color: context.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: context.w(24),
                  ),
                ),
              ),
            if (onEdit != null) ...[
              if (onAdd != null) SizedBox(width: context.w(12)),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  width: context.w(40),
                  height: context.w(40),
                  decoration: BoxDecoration(
                    color: context.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mode_edit_rounded,
                    color: Colors.white,
                    size: context.w(20),
                  ),
                ),
              ),
            ],
            if (onShare != null) ...[
              if (onEdit != null || onAdd != null)
                SizedBox(width: context.w(12)),
              GestureDetector(
                onTap: onShare,
                child: Container(
                  width: context.w(40),
                  height: context.w(40),
                  decoration: BoxDecoration(
                    color: context.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.share,
                    color: Colors.white,
                    size: context.w(20),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
