import 'dart:io';

import 'package:drov/data/remote/products_dal.dart';
import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/products_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class GalleryCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final ProductsDal _productsDal = ProductsDal();
  final UserDal _userDal = UserDal();
  final RxList<ProductDto> allGalleries = <ProductDto>[].obs;

  final addGalleryNameCtrl = TextEditingController();
  final addGalleryDescriptionCtrl = TextEditingController();
  final addSelectedImage = Rxn<XFile>();
  final addSelectedImagePath = ''.obs;
  final Rxn<int> addGalleryImageId = Rxn<int>();

  final editGalleryNameCtrl = TextEditingController();
  final editGalleryDescriptionCtrl = TextEditingController();
  final editSelectedImage = Rxn<XFile>();
  final editSelectedImagePath = ''.obs;
  final Rxn<int> editGalleryImageId = Rxn<int>();
  final RxnString addGalleryNameError = RxnString();
  final RxnString addGalleryImageError = RxnString();
  final RxnString editGalleryNameError = RxnString();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init()async{
    try{
      isLoading.value = true;
      await getAllGalleries();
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

  Future<void> getAllGalleries() async {
    final response = await _productsDal.getAllProduct(productType: ProductType.Gallery.toJson());
    if (response.success) {
      allGalleries.value = response.data??[];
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

  Future<void> addGallery()async{
    if(!addProductValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      var fileName = addSelectedImage.value!.name;
      var bytes = await addSelectedImage.value!.readAsBytes();
      final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
      if (uploadImageResponse.success) {
        addGalleryImageId.value = uploadImageResponse.data?.id;
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'failureInUploadImage'.tr,
          subTitle: uploadImageResponse.message,
        );
        return;
      }
      final addProductResponse = await _productsDal.addProduct(AddProductDto(
        userId: homeCtrl.userProfile.value!.id!,
        name: addGalleryNameCtrl.text,
        description: addGalleryDescriptionCtrl.text,
        productImageId: addGalleryImageId.value,
        price: null,
        productType: ProductType.Gallery,
      ));
      if (addProductResponse.success) {
        await getAllGalleries();
        Get.back();
        clearAddGalleryFields();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: addProductResponse.message,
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
  void clearAddGalleryFields() {
    addGalleryNameCtrl.clear();
    addGalleryDescriptionCtrl.clear();
    addSelectedImage.value = null;
    addSelectedImagePath.value = '';
    addGalleryNameError.value = null;
    addGalleryImageError.value = null;
  }
  bool addProductValidationPassed(){
    addGalleryNameError.value = null;
    addGalleryImageError.value = null;
    bool isValid = true;
    if(addGalleryNameCtrl.text.isEmpty) {
      addGalleryNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(addSelectedImage.value==null) {
      addGalleryImageError.value = 'fillFieldError'.tr;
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
  void populateEditFields(ProductDto product) {
    editGalleryNameCtrl.text = product.name ?? '';
    editGalleryDescriptionCtrl.text = product.description ?? '';
  }
  void clearEditGalleryFields() {
    editGalleryNameCtrl.clear();
    editGalleryDescriptionCtrl.clear();
    editGalleryNameError.value = null;
  }
  Future<void> editGallery(ProductDto product) async {
    if (!editProductValidationPassed()) return;
    try {
      isButtonLoading.value = true;
      int? finalProductImageId = product.productImageId;
      if (editSelectedImage.value != null) {
        var fileName = editSelectedImage.value!.name;
        var bytes = await editSelectedImage.value!.readAsBytes();
        final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
        if (uploadImageResponse.success) {
          finalProductImageId = uploadImageResponse.data?.id;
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

      final editProductDto = EditProductDto(
        id: product.id,
        productImageId: finalProductImageId,
        name: editGalleryNameCtrl.text,
        description: editGalleryDescriptionCtrl.text,
        price: null,
        productType: ProductType.Gallery,
      );

      final response = await _productsDal.updateProduct(editProductDto);

      if (response.success) {
        await getAllGalleries();
        Get.back();
        clearEditGalleryFields();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'galleryUpdatedSuccessfully'.tr,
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
  Future<void> deleteProduct(int productId) async {
    try {
      isDeleteButtonLoading.value = true;
      final response = await _productsDal.deleteProduct(id: productId);
      if (response.success) {
        await getAllGalleries();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'galleryDeletedSuccessfully'.tr,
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
  bool editProductValidationPassed(){
    editGalleryNameError.value = null;
    bool isValid = true;
    if(editGalleryNameCtrl.text.isEmpty) {
      editGalleryNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    return isValid;
  }


  @override
  void onClose() {
    addGalleryNameCtrl.dispose();
    addGalleryDescriptionCtrl.dispose();
    editGalleryNameCtrl.dispose();
    editGalleryDescriptionCtrl.dispose();
    super.onClose();
  }
}