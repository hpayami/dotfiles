import 'dart:io';

import 'package:drov/data/remote/personnel_dal.dart';
import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/personnel_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class PersonnelCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final isResetButtonLoading = false.obs;
  final PersonnelDal _personnelDal = PersonnelDal();
  final UserDal _userDal = UserDal();
  final RxList<PersonnelDto> allPersonnel = <PersonnelDto>[].obs;

  final addPersonnelNameCtrl = TextEditingController();
  final addPersonnelDescriptionCtrl = TextEditingController();
  final addSelectedImage = Rxn<XFile>();
  final addSelectedImagePath = ''.obs;
  final Rxn<int> addPersonnelImageId = Rxn<int>();

  final editPersonnelNameCtrl = TextEditingController();
  final editPersonnelDescriptionCtrl = TextEditingController();
  final editSelectedImage = Rxn<XFile>();
  final editSelectedImagePath = ''.obs;
  final Rxn<int> editPersonnelImageId = Rxn<int>();
  final RxnString addPersonnelNameError = RxnString();
  final RxnString addPersonnelImageError = RxnString();
  final RxnString editPersonnelNameError = RxnString();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init()async{
    try{
      isLoading.value = true;
      await getAllPersonnel();
    }catch(e){
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: 'unknownErrorMessage'.tr,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getAllPersonnel() async {
    final response = await _personnelDal.getAllPersonnel();
    if (response.success) {
      allPersonnel.value = response.data??[];
    } else {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: response.message,
      );
    }
  }

  Future<void> selectImage(ImageSource imageSource)async{
    File? croppedImage;
    try{
      final selectedImg = await ImagePicker().pickImage(source: imageSource);
      if (selectedImg == null) return;
      croppedImage = await _cropImage(imageFile: File(selectedImg.path));
      if (croppedImage == null) return;
      addSelectedImage.value = XFile(croppedImage.path);
      addSelectedImagePath.value = addSelectedImage.value!.path;
    }catch(e){
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    }
  }
  Future<File?> _cropImage({required File imageFile}) async {
    try {
      CroppedFile? croppedImg =
      await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        compressQuality: 100,
        aspectRatio: CropAspectRatio(ratioX: 4, ratioY: 5),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'cropPageTitle'.tr,
            hideBottomControls: true,
          ),
          IOSUiSettings(
            title: 'cropPageTitle'.tr,
            aspectRatioPickerButtonHidden: true,
          ),
        ],
      );
      if (croppedImg == null) {
        return null;
      } else {
        return File(croppedImg.path);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<void> addPersonnel()async{
    if(!addPersonnelValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      var fileName = addSelectedImage.value!.name;
      var bytes = await addSelectedImage.value!.readAsBytes();
      final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
      if (uploadImageResponse.success) {
        addPersonnelImageId.value = uploadImageResponse.data?.id;
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'failureInUploadImage'.tr,
          subTitle: uploadImageResponse.message,
        );
        return;
      }
      final addPersonnelResponse = await _personnelDal.addPersonnel(AddPersonnelDto(
        fullName: addPersonnelNameCtrl.text,
        description: addPersonnelDescriptionCtrl.text,
        profileImageId: addPersonnelImageId.value,
      ));
      if (addPersonnelResponse.success) {
        await getAllPersonnel();
        Get.back();
        clearAddPersonnelFields();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: addPersonnelResponse.message,
        );
      }
    }catch(e){
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    }finally{
      isButtonLoading.value = false;
    }
  }
  void clearAddPersonnelFields() {
    addPersonnelNameCtrl.clear();
    addPersonnelDescriptionCtrl.clear();
    addSelectedImage.value = null;
    addSelectedImagePath.value = '';
    addPersonnelNameError.value = null;
    addPersonnelImageError.value = null;
  }
  bool addPersonnelValidationPassed(){
    addPersonnelNameError.value = null;
    addPersonnelImageError.value = null;
    bool isValid = true;
    if(addPersonnelNameCtrl.text.isEmpty) {
      addPersonnelNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(addSelectedImage.value==null) {
      addPersonnelImageError.value = 'fillFieldError'.tr;
      isValid = false;
    }

    return isValid;
  }


  Future<void> selectEditImage(ImageSource imageSource) async {
    File? croppedImage;
    try{
      final selectedImg = await ImagePicker().pickImage(source: imageSource);
      if (selectedImg == null) return;
      croppedImage = await _cropImage(imageFile: File(selectedImg.path));
      if (croppedImage == null) return;
      editSelectedImage.value = XFile(croppedImage.path);
      editSelectedImagePath.value = editSelectedImage.value!.path;
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    }
  }
  void populateEditFields(PersonnelDto product) {
    editPersonnelNameCtrl.text = product.fullName ?? '';
    editPersonnelDescriptionCtrl.text = product.description ?? '';
  }
  void clearEditPersonnelFields() {
    editPersonnelNameCtrl.clear();
    editPersonnelDescriptionCtrl.clear();
    editPersonnelNameError.value = null;
  }
  Future<void> editPersonnel(PersonnelDto personnel) async {
    if (!editPersonnelValidationPassed()) return;
    try {
      isButtonLoading.value = true;
      int? finalPersonnelImageId = personnel.profileImageId;
      if (editSelectedImage.value != null) {
        var fileName = editSelectedImage.value!.name;
        var bytes = await editSelectedImage.value!.readAsBytes();
        final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
        if (uploadImageResponse.success) {
          finalPersonnelImageId = uploadImageResponse.data?.id;
          editSelectedImage.value = null;
          editSelectedImagePath.value = '';
        } else {
          showStickySnackBar(
            context: Get.overlayContext ?? Get.context!,
            type: SnackType.error,
            title: 'failureInUploadImage'.tr,
            subTitle: uploadImageResponse.message,
          );
          return;
        }
      }

      final editPersonnelDto = EditPersonnelDto(
        id: personnel.id,
        profileImageId: finalPersonnelImageId,
        fullName: editPersonnelNameCtrl.text,
        description: editPersonnelDescriptionCtrl.text,
        parentUserId: homeCtrl.userProfile.value!.id!,
      );

      final response = await _personnelDal.updatePersonnel(editPersonnelDto);

      if (response.success) {
        await getAllPersonnel();
        Get.back();
        clearEditPersonnelFields();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'personnelUpdatedSuccessfully'.tr,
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
  Future<void> deletePersonnel(int personnelId) async {
    try {
      isDeleteButtonLoading.value = true;
      final response = await _personnelDal.deletePersonnel(id: personnelId);
      if (response.success) {
        await getAllPersonnel();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'personnelDeletedSuccessfully'.tr,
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
      isDeleteButtonLoading.value = false;
    }
  }
  bool editPersonnelValidationPassed(){
    editPersonnelNameError.value = null;
    bool isValid = true;
    if(editPersonnelNameCtrl.text.isEmpty) {
      editPersonnelNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    return isValid;
  }

  Future<void> resetRates() async {
    try {
      isResetButtonLoading.value = true;
      final response = await _personnelDal.resetRates();
      if (response.success) {
        await getAllPersonnel();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'personnelResetRatesSuccessfully'.tr,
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
      isResetButtonLoading.value = false;
    }
  }

  @override
  void onClose() {
    addPersonnelNameCtrl.dispose();
    addPersonnelDescriptionCtrl.dispose();
    editPersonnelNameCtrl.dispose();
    editPersonnelDescriptionCtrl.dispose();
    super.onClose();
  }
}