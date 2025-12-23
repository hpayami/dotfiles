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


class ProductsCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final ProductsDal _productsDal = ProductsDal();
  final UserDal _userDal = UserDal();
  final RxList<ProductDto> allProducts = <ProductDto>[].obs;

  final addProductNameCtrl = TextEditingController();
  final addProductDescriptionCtrl = TextEditingController();
  final addProductPriceCtrl = TextEditingController();
  final addSelectedImage = Rxn<XFile>();
  final addSelectedImagePath = ''.obs;
  final Rxn<int> addProductImageId = Rxn<int>();

  final editProductNameCtrl = TextEditingController();
  final editProductDescriptionCtrl = TextEditingController();
  final editProductPriceCtrl = TextEditingController();
  final editSelectedImage = Rxn<XFile>();
  final editSelectedImagePath = ''.obs;
  final Rxn<int> editProductImageId = Rxn<int>();
  final RxnString addProductNameError = RxnString();
  final RxnString addProductImageError = RxnString();
  final RxnString editProductNameError = RxnString();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init()async{
    try{
      isLoading.value = true;
      await getAllProducts();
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

  Future<void> getAllProducts() async {
    final response = await _productsDal.getAllProduct(productType: ProductType.Products.toJson());
    if (response.success) {
      allProducts.value = response.data??[];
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

  Future<void> addProduct()async{
    if(!addProductValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      var fileName = addSelectedImage.value!.name;
      var bytes = await addSelectedImage.value!.readAsBytes();
      final uploadImageResponse = await _userDal.uploadFile(fileName, bytes);
      if (uploadImageResponse.success) {
        addProductImageId.value = uploadImageResponse.data?.id;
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
        name: addProductNameCtrl.text,
        description: addProductDescriptionCtrl.text,
        price: addProductPriceCtrl.text.isEmpty? null : int.parse(addProductPriceCtrl.text).toDouble(),
        productImageId: addProductImageId.value,
        productType: ProductType.Products,
      ));
      if (addProductResponse.success) {
        await getAllProducts();
        Get.back();
        clearAddProductFields();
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
  void clearAddProductFields() {
    addProductNameCtrl.clear();
    addProductDescriptionCtrl.clear();
    addProductPriceCtrl.clear();
    addSelectedImage.value = null;
    addSelectedImagePath.value = '';
    addProductNameError.value = null;
    addProductImageError.value = null;
  }
  bool addProductValidationPassed(){
    addProductNameError.value = null;
    addProductImageError.value = null;
    bool isValid = true;
    if(addProductNameCtrl.text.isEmpty) {
      addProductNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(addSelectedImage.value==null) {
      addProductImageError.value = 'fillFieldError'.tr;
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
    editProductNameCtrl.text = product.name ?? '';
    editProductDescriptionCtrl.text = product.description ?? '';
    editProductPriceCtrl.text = product.price?.toInt().toString() ?? '';
    // If handling image replacement, populate editSelectedImage/Path here
  }
  void clearEditProductFields() {
    editProductNameCtrl.clear();
    editProductDescriptionCtrl.clear();
    editProductPriceCtrl.clear();
    editProductNameError.value = null;
  }
  Future<void> editProduct(ProductDto product) async {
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
        name: editProductNameCtrl.text,
        description: editProductDescriptionCtrl.text,
        price: editProductPriceCtrl.text.isEmpty
            ? null
            : double.tryParse(editProductPriceCtrl.text),
        productType: ProductType.Products,
      );

      final response = await _productsDal.updateProduct(editProductDto);

      if (response.success) {
        await getAllProducts();
        Get.back();
        clearEditProductFields();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'productUpdatedSuccessfully'.tr,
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
        await getAllProducts();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'productDeletedSuccessfully'.tr,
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
    editProductNameError.value = null;
    bool isValid = true;
    if(editProductNameCtrl.text.isEmpty) {
      editProductNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    return isValid;
  }


  @override
  void onClose() {
    // Add Product Controllers
    addProductNameCtrl.dispose();
    addProductDescriptionCtrl.dispose();
    addProductPriceCtrl.dispose();

    // Edit Product Controllers
    editProductNameCtrl.dispose();
    editProductDescriptionCtrl.dispose();
    editProductPriceCtrl.dispose();

    super.onClose();
  }
}