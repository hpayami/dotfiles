import 'dart:io';

import 'package:drov/data/remote/payment_info_dal.dart';
import 'package:drov/models/payment_info_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';



class GeneralInfoCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final PaymentInfoDal _paymentInfoDal = PaymentInfoDal();
  final RxList<PaymentInformationDto> allPayments = <PaymentInformationDto>[].obs;
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController ibanNumberCtrl = TextEditingController();
  final TextEditingController bankNameCtrl = TextEditingController();
  final RxnString fullNameError = RxnString();
  final RxnString ibanError = RxnString();
  final RxnString bankNameError = RxnString();

  @override
  void onInit() {
    getAllPayments();
    super.onInit();
  }


  Future<void> getAllPayments() async {
    final response = await _paymentInfoDal.getAllPaymentInfos();
    if (response.success) {
      allPayments.value = response.data??[];
    } else {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: response.message,
      );
    }
  }

  void clearAddPaymentFields(){
    fullNameCtrl.clear();
    ibanNumberCtrl.clear();
    bankNameCtrl.clear();
    fullNameError.value = null;
    ibanError.value = null;
    bankNameError.value = null;
  }
  Future<void> addPayment()async{
    if(!validationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _paymentInfoDal.addSPaymentInfo(AddPaymentDto(
        userId: homeCtrl.userProfile.value!.id!,
        fullName: fullNameCtrl.text,
        ibanNumber: ibanNumberCtrl.text,
        bankName: bankNameCtrl.text,
      ));
      if (response.success) {
        await getAllPayments();
        Get.back();
        clearAddPaymentFields();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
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
  Future<void> editPayment(int id)async{
    if(!validationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _paymentInfoDal.updatePaymentInfo(UpdatePaymentDto(
        id: id,
        fullName: fullNameCtrl.text,
        ibanNumber: ibanNumberCtrl.text,
        bankName: bankNameCtrl.text,
      ));
      if (response.success) {
        await getAllPayments();
        Get.back();
        clearAddPaymentFields();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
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
  Future<void> deletePayment(int id)async{
    try{
      isDeleteButtonLoading.value = true;
      final response = await _paymentInfoDal.deletePaymentInfo(id: id);
      if (response.success) {
        await getAllPayments();
        Get.back();
        clearAddPaymentFields();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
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
      isDeleteButtonLoading.value = false;
    }
  }

  bool validationPassed(){
    fullNameError.value = null;
    ibanError.value = null;
    bankNameError.value = null;
    bool isValid = true;
    if(fullNameCtrl.text.isEmpty) {
      fullNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(bankNameCtrl.text.isEmpty) {
      bankNameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if(ibanNumberCtrl.text.isEmpty) {
      ibanError.value = 'fillFieldError'.tr;
      isValid = false;
    }else{
      if(ibanNumberCtrl.text.length<26 || !ibanNumberCtrl.text.startsWith('TR')){
        ibanError.value = 'ibanFieldErrorMessage'.tr;
        isValid = false;
      }
    }
    return isValid;
  }
}


class ContactShareService {

  // Main method to share contact
  static Future<bool> shareContact({
    required String name,
    String? phone,
    String? email,
    String? organization,
    String? title,
  }) async {
    try {
      // Validate input
      if (name.isEmpty) {
        _showError('Name is required');
        return false;
      }

      // Create vCard content
      String vCardContent = _createVCard(
        name: name,
        phone: phone,
        email: email,
        organization: organization,
        title: title,
      );

      // Create and share file
      bool result = await _shareVCardFile(vCardContent, name);
      return result;

    } catch (e) {
      _showError('Failed to share contact: ${e.toString()}');
      return false;
    }
  }

  // Create vCard string with more fields
  static String _createVCard({
    required String name,
    String? phone,
    String? email,
    String? organization,
    String? title,
  }) {
    StringBuffer vCard = StringBuffer();
    vCard.writeln('BEGIN:VCARD');
    vCard.writeln('VERSION:3.0');
    vCard.writeln('FN:$name');

    if (phone != null && phone.isNotEmpty) {
      vCard.writeln('TEL:$phone');
    }

    if (email != null && email.isNotEmpty) {
      vCard.writeln('EMAIL:$email');
    }

    if (organization != null && organization.isNotEmpty) {
      vCard.writeln('ORG:$organization');
    }

    if (title != null && title.isNotEmpty) {
      vCard.writeln('TITLE:$title');
    }

    vCard.writeln('END:VCARD');

    return vCard.toString();
  }

  // Create and share vCard file
  static Future<bool> _shareVCardFile(String vCardContent, String name) async {
    try {
      // Get temporary directory
      final tempDir = await getTemporaryDirectory();
      final fileName = '${name.replaceAll(RegExp(r'[^\w\s-]'), '').trim()}_${DateTime.now().millisecondsSinceEpoch}.vcf';
      final filePath = '${tempDir.path}/$fileName';

      // Create file
      final file = File(filePath);
      await file.writeAsString(vCardContent, flush: true);



      await SharePlus.instance.share(
        ShareParams(
          downloadFallbackEnabled: true,
          title: 'Contact: $name',
          files: [XFile(file.path)],
        ),
      );

      // Clean up file after sharing (optional)
      // await file.delete();

      return true;

    } catch (e) {
      _showError('Failed to create contact file: ${e.toString()}');
      return false;
    }
  }

  // Show error message
  static void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}

class HoursCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
}