import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/remote/socialMedia_dal.dart';
import '../../models/socialMedia_models.dart';
import '../home/home_ctrl.dart';
import '../widgets/dialogs.dart';

class SocialMediaCtrl extends GetxController {
  final SocialMediaDal _socialMediaDal = Get.find<SocialMediaDal>();
  final HomeCtrl homeCtrl = Get.find<HomeCtrl>();

  final allSocialMedias = <GetSocialMediasResponseDTO>[].obs;
  final ExpansionTileController expansionTileController = ExpansionTileController();
  final socialUsernameCtrl = TextEditingController();
  final socialMediaType = Rxn<SocialMediaType>();

  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;

  @override
  void onReady() {
    super.onReady();
    getAllSocialMedias();
  }

  @override
  void onClose() {
    socialUsernameCtrl.dispose();
    expansionTileController.dispose();
    super.onClose();
  }

  Future<void> getAllSocialMedias() async {
    final response = await _socialMediaDal.getAllSocialMedias();
    if (response.success) {
      allSocialMedias.value = response.data ?? [];
    } else {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: response.message,
      );
    }
  }

  String getSocialMediaLogo({required int typeID}) {
    switch (typeID) {
      case 0:
        return 'assets/svgs/Instagram.svg';
      case 1:
        return 'assets/svgs/Facebook.svg';
      case 2:
        return 'assets/svgs/Twitter.svg';
      case 3:
        return 'assets/svgs/LinkedIn.svg';
      case 4:
        return 'assets/svgs/TikTok.svg';
      case 5:
        return 'assets/svgs/YouTube.svg';
      case 6:
        return 'assets/svgs/Snapchat.svg';
      case 7:
        return 'assets/svgs/Pinterest.svg';
      case 8:
        return 'assets/svgs/Reddit.svg';
      case 9:
        return 'assets/svgs/Tumblr.svg';
      case 10:
        return 'assets/svgs/WhatsApp.svg';
      case 11:
        return 'assets/svgs/Telegram.svg';
      case 12:
        return 'assets/svgs/Discord.svg';
      case 13:
        return 'assets/svgs/Other.svg';
      case 14:
        return 'assets/svgs/google.svg';
      default:
        return 'assets/svgs/Other.svg';
    }
  }

  String getSocialMediaName(int typeID) {
    try {
      final typeString = SocialMediaType.fromIndex(typeID);
      return typeString.tr;
    } catch (e) {
      return 'Other'.tr;
    }
  }

  Future<bool> launchSocialUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (e) {
      debugPrint('Error launching URL: $e');
      return false;
    }
  }

  void clearAddSocialFields() {
    socialUsernameCtrl.clear();
    socialMediaType.value = null;
  }

  Future<void> addSocialMedia() async {
    if (socialMediaType.value == null || socialUsernameCtrl.text.isEmpty) return;
    try {
      isButtonLoading.value = true;
      final response = await _socialMediaDal.addSocialMedia(
        AddSocialMediaRequestDTO(
          userId: homeCtrl.userProfile.value!.id!,
          socialMediaPlatform: socialMediaType.value!.toJson(),
          address: socialUsernameCtrl.text,
        ),
      );
      if (response.success) {
        await getAllSocialMedias();
        Get.back();
        clearAddSocialFields();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'socialMediaAddedSuccessfully'.tr,
        );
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
        subTitle: e.toString(),
      );
    } finally {
      isButtonLoading.value = false;
    }
  }

  Future<void> deleteSocialMedia(int id) async {
    try {
      isDeleteButtonLoading.value = true;
      final response = await _socialMediaDal.deleteSocialMedia(id: id);
      if (response.success) {
        await getAllSocialMedias();
        Get.back();
        clearAddSocialFields();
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
        subTitle: e.toString(),
      );
    } finally {
      isDeleteButtonLoading.value = false;
    }
  }

  Future<void> editSocialMedia(int id) async {
    if (socialMediaType.value == null || socialUsernameCtrl.text.isEmpty) return;
    try {
      isButtonLoading.value = true;
      final response = await _socialMediaDal.updateSocialMedia(
        UpdateSocialMediaRequestDTO(
          id: id,
          socialMediaPlatform: socialMediaType.value!.toJson(),
          address: socialUsernameCtrl.text,
        ),
      );
      if (response.success) {
        await getAllSocialMedias();
        Get.back();
        clearAddSocialFields();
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
        subTitle: e.toString(),
      );
    } finally {
      isButtonLoading.value = false;
    }
  }
}