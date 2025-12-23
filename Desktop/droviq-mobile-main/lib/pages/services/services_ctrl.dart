import 'package:drov/data/remote/products_dal.dart';
import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/products_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'dart:io';


class ServicesCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final ProductsDal _productsDal = ProductsDal();
  final UserDal _userDal = UserDal();
  final RxList<ProductDto> allServices = <ProductDto>[].obs;

  final addServiceNameCtrl = TextEditingController();
  final addServiceDescriptionCtrl = TextEditingController();
  final addServicePriceCtrl = TextEditingController();
  final addServiceOldPriceCtrl = TextEditingController();
  final addSelectedImage = Rxn<XFile>();
  final addSelectedImagePath = ''.obs;
  final Rxn<int> addServiceImageId = Rxn<int>();

  final editServiceNameCtrl = TextEditingController();
  final editServiceDescriptionCtrl = TextEditingController();
  final editServicePriceCtrl = TextEditingController();
  final editServiceOldPriceCtrl = TextEditingController();
  final editSelectedImage = Rxn<XFile>();
  final editSelectedImagePath = ''.obs;
  final Rxn<int> editServiceImageId = Rxn<int>();
  final RxnString addServiceNameError = RxnString();
  final RxnString addServiceImageError = RxnString();
  final RxnString editServiceNameError = RxnString();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init()async{
    try{
      isLoading.value = true;
      await getAllServices();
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

  Future<void> getAllServices() async {
    final response = await _productsDal.getAllProduct(productType: ProductType.Services.toJson());
    if (response.success) {
      allServices.value = response.data??[];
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

  Future<void> addService()async{
    if(!addServiceValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      var fileName = addSelectedImage.value!.name;
      var bytes = await addSelectedImage.value!.readAsBytes();
      final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
      if (uploadImageResponse.success) {
        addServiceImageId.value = uploadImageResponse.data?.id;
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
        name: addServiceNameCtrl.text,
        description: addServiceDescriptionCtrl.text,
        price: addServicePriceCtrl.text.isEmpty
            ? null
            : int.parse(addServicePriceCtrl.text).toDouble(),
        oldPrice: addServiceOldPriceCtrl.text.isEmpty
            ? null
            : int.parse(addServiceOldPriceCtrl.text).toDouble(),
        productImageId: addServiceImageId.value,
        productType: ProductType.Services,
      ));
      if (addProductResponse.success) {
        await getAllServices();
        Get.back();
        clearAddServiceFields();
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
  void clearAddServiceFields() {
    addServiceNameCtrl.clear();
    addServiceDescriptionCtrl.clear();
    addServicePriceCtrl.clear();
    addServiceOldPriceCtrl.clear();
    addSelectedImage.value = null;
    addSelectedImagePath.value = '';
    addServiceNameError.value = null;
    addServiceImageError.value = null;
  }
  bool addServiceValidationPassed(){
    addServiceNameError.value = null;
    addServiceImageError.value = null;
    bool isValid = true;
    if(addServiceNameCtrl.text.isEmpty) {
      addServiceNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(addSelectedImage.value==null) {
      addServiceImageError.value = 'fillFieldError'.tr;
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
    editServiceNameCtrl.text = product.name ?? '';
    editServiceDescriptionCtrl.text = product.description ?? '';
    editServicePriceCtrl.text = product.price?.toInt().toString() ?? '';
    editServiceOldPriceCtrl.text = product.oldPrice?.toInt().toString() ?? '';
  }
  void clearEditServiceFields() {
    editServiceNameCtrl.clear();
    editServiceDescriptionCtrl.clear();
    editServicePriceCtrl.clear();
    editServiceOldPriceCtrl.clear();
    editServiceNameError.value = null;
  }
  Future<void> editService(ProductDto product) async {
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
        name: editServiceNameCtrl.text,
        description: editServiceDescriptionCtrl.text,
        price: editServicePriceCtrl.text.isEmpty
            ? null
            : double.tryParse(editServicePriceCtrl.text),
        oldPrice: editServiceOldPriceCtrl.text.isEmpty
            ? null
            : double.tryParse(editServiceOldPriceCtrl.text),
        productType: ProductType.Services,
      );

      final response = await _productsDal.updateProduct(editProductDto);

      if (response.success) {
        await getAllServices();
        Get.back();
        clearEditServiceFields();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'serviceUpdatedSuccessfully'.tr,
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
  Future<void> deleteService(int productId) async {
    try {
      isDeleteButtonLoading.value = true;
      final response = await _productsDal.deleteProduct(id: productId);
      if (response.success) {
        await getAllServices();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'serviceDeletedSuccessfully'.tr,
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
    editServiceNameError.value = null;
    bool isValid = true;
    if(editServiceNameCtrl.text.isEmpty) {
      editServiceNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    return isValid;
  }


  @override
  void onClose() {
    // Add Product Controllers
    addServiceNameCtrl.dispose();
    addServiceDescriptionCtrl.dispose();
    addServicePriceCtrl.dispose();
    addServiceOldPriceCtrl.dispose();

    // Edit Product Controllers
    editServiceNameCtrl.dispose();
    editServiceDescriptionCtrl.dispose();
    editServicePriceCtrl.dispose();
    editServiceOldPriceCtrl.dispose();

    super.onClose();
  }
}