import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../models/socialMedia_models.dart';
import '../widgets/dialogs.dart';
import 'social_media_ctrl.dart';

class SocialMediaPage extends GetView<SocialMediaCtrl> {
  const SocialMediaPage({super.key});

  Future<dynamic> _showAddSocialModal(BuildContext context) {
    controller.clearAddSocialFields();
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
                  'addSocialMediaModalTitle'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                    height: 1.70,
                  ),
                ),
                SizedBox(height: context.h(24)),
                // Social Media Type Dropdown
                _buildModalDropdownField(
                  context,
                  label: 'addSocialMediaModalTypeHeader'.tr,
                  selectedValue: controller.socialMediaType.value,
                  onChanged: (type) {
                    controller.socialMediaType.value = type;
                    Future.delayed(
                      const Duration(milliseconds: 100),
                      () => controller.expansionTileController.collapse(),
                    );
                  },
                  expansionTileController: controller.expansionTileController,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addSocialMediaModalUserNameHeader'.tr,
                  controller: controller.socialUsernameCtrl,
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addSocialMediaModalButtonText'.tr,
                  onPressed: () => controller.addSocialMedia(),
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

  Future<dynamic> _showEditSocialModal(
    BuildContext context,
    GetSocialMediasResponseDTO socialMedia,
  ) {
    controller.socialUsernameCtrl.text = socialMedia.address ?? '';
    controller.socialMediaType.value = SocialMediaType.fromString(
      SocialMediaType.fromIndex(socialMedia.socialMediaPlatform!),
    );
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
                  '${'common.edit'.tr} ${'tabBarSocialMedia'.tr}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.fs(16),
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                    height: 1.70,
                  ),
                ),
                SizedBox(height: context.h(24)),
                _buildReadOnlyField(
                  context,
                  label: 'addSocialMediaModalTypeHeader'.tr,
                  value: SocialMediaType.fromIndex(
                    socialMedia.socialMediaPlatform!,
                  ).tr,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addSocialMediaModalUserNameHeader'.tr,
                  controller: controller.socialUsernameCtrl,
                ),
                SizedBox(height: context.h(32)),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalButton(
                        context,
                        text: 'editSocialMediaModalDeleteButtonText'.tr,
                        onPressed: () => controller.deleteSocialMedia(socialMedia.id!),
                        isLoading: controller.isDeleteButtonLoading.value,
                        backgroundColor: context.error,
                        textColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: context.w(12)),
                    Expanded(
                      child: _buildModalButton(
                        context,
                        text: 'editSocialMediaModalEditButtonText'.tr,
                        onPressed: () => controller.editSocialMedia(socialMedia.id!),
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

  Widget _buildReadOnlyField(
    BuildContext context, {
    required String label,
    required String value,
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
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.black,
                fontSize: context.fs(16),
                fontFamily: context.inter,
                fontWeight: FontWeight.w400,
                height: 1.70,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModalDropdownField(
    BuildContext context, {
    required String label,
    required SocialMediaType? selectedValue,
    required Function(SocialMediaType?) onChanged,
    required ExpansionTileController expansionTileController,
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
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Theme(
            data: ThemeData(
              splashColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              dividerColor: Colors.transparent,
              expansionTileTheme: ExpansionTileThemeData(
                backgroundColor: const Color(0xFFF8F8F8),
                collapsedBackgroundColor: const Color(0xFFF8F8F8),
              ),
            ),
            child: ExpansionTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              collapsedShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              controller: expansionTileController,
              title: Text(
                (selectedValue?.toJson() ?? 'addSocialMediaModalTypeHint').tr,
                style: TextStyle(
                  fontFamily: context.inter,
                  fontWeight: FontWeight.w400,
                  color: selectedValue != null ? Colors.black : context.textSecondary,
                  fontSize: context.fs(16),
                ),
              ),
              children: [
                const Divider(height: 1, thickness: 1),
                ...SocialMediaType.values.map((type) {
                  return ListTile(
                    title: Text(
                      type.toString().split('.').last.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                        fontSize: context.fs(16),
                      ),
                    ),
                    selected: selectedValue == type,
                    onTap: () => onChanged(type),
                    trailing: selectedValue == type
                        ? Icon(Icons.check, color: context.yellow)
                        : null,
                  );
                }),
              ],
            ),
          ),
        ),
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
                      'tabBarSocialMedia'.tr,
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
            child: Padding(
              padding: EdgeInsets.all(context.w(24)),
              child: Obx(() {
                if (controller.allSocialMedias.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LottieHelper.emptyAnimation(size: 200),
                        SizedBox(height: context.h(32)),
                        Text(
                          'empty.social_media'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: context.poppins,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(20),
                          ),
                        ),
                        SizedBox(height: context.h(12)),
                        Text(
                          'socialMediaProfileTapTxt'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: context.roboto,
                            color: context.textSecondary,
                            fontSize: context.fs(14),
                          ),
                        ),
                        SizedBox(height: context.h(32)),
                        _buildModalButton(
                          context,
                          text: 'common.add'.tr,
                          onPressed: () => _showAddSocialModal(context),
                          isLoading: false,
                          backgroundColor: context.yellow,
                        ),
                      ],
                    ),
                  );
                }

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: context.w(16),
                        mainAxisSpacing: context.h(16),
                        childAspectRatio: 0.85,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final item = controller.allSocialMedias[index];
                          return TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: Duration(milliseconds: 300 + (index * 50)),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return Transform.scale(
                                scale: 0.8 + (value * 0.2),
                                child: Opacity(opacity: value, child: child),
                              );
                            },
                            child: _buildSocialMediaCard(context, item),
                          );
                        },
                        childCount: controller.allSocialMedias.length,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'social_media_fab',
        onPressed: () => _showAddSocialModal(context),
        backgroundColor: context.yellow,
        foregroundColor: Colors.white,
        icon: Container(
          width: context.w(32),
          height: context.h(32),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.add, color: context.yellow, size: context.w(20)),
        ),
        label: Text(
          'common.add'.tr.toUpperCase(),
          style: TextStyle(
            fontFamily: context.inter,
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: context.fs(14),
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildSocialMediaCard(
    BuildContext context,
    GetSocialMediasResponseDTO item,
  ) {
    return GestureDetector(
      onTap: () {
        areYouShoreDialog(
          title: 'socialMediaAreYouShoreDialogTxt'.tr,
          onOk: () {
            Get.back();
            final url = item.address ?? '';
            controller.launchSocialUrl(url);
          },
        );
      },
      onLongPress: () => _showEditSocialModal(context, item),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: context.yellow.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: SvgPicture.asset(
                controller.getSocialMediaLogo(
                  typeID: item.socialMediaPlatform ?? 13,
                ),
                width: context.w(56),
                height: context.w(56),
              ),
            ),
            Positioned(
              top: context.h(8),
              right: context.w(8),
              child: GestureDetector(
                onTap: () => _showEditSocialModal(context, item),
                child: Container(
                  padding: EdgeInsets.all(context.w(6)),
                  decoration: BoxDecoration(
                    color: context.yellow.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.edit_rounded,
                    color: context.yellow,
                    size: context.w(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
