import 'package:drov/data/remote/survey_questions_dal.dart';
import 'package:drov/models/survey_questions_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SurveyQuestionsCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final SurveyQuestionsDal _surveyQuestionsDal = SurveyQuestionsDal();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final RxList<SurveyQuestionsDto> allSurveyQuestions = <SurveyQuestionsDto>[].obs;


  final questionsCtrl = TextEditingController();
  final RxnString addQuestionError = RxnString();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init() async {
    try {
      isLoading.value = true;
      await getAllSurveyQuestions();
    } catch (e) {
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

  Future<void> getAllSurveyQuestions() async {
    try {
      final response = await _surveyQuestionsDal.getAllSurveyQuestions();
      if (response.success) {
        allSurveyQuestions.value = response.data!;
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message
        );
      }
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    }
  }

  Future<void> addSurveyQuestion()async{
    if(!addSurveyQuestionsValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _surveyQuestionsDal.addSurveyQuestions(AddSurveyQuestionsDto(
        question: questionsCtrl.text,
      ));
      if (response.success) {
        await getAllSurveyQuestions();
        Get.back();
        clearFields();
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
  void clearFields() {
    questionsCtrl.clear();
    addQuestionError.value = null;
  }
  bool addSurveyQuestionsValidationPassed(){
    addQuestionError.value = null;
    bool isValid = true;
    if(questionsCtrl.text.isEmpty) {
      addQuestionError.value = 'fillFieldError'.tr;
      isValid = false;
    }

    return isValid;
  }

  Future<void> populateEditFields(SurveyQuestionsDto question) async{
    questionsCtrl.text = question.question ?? '';
  }
  Future<void> editSurveyQuestions(SurveyQuestionsDto surveyQuestions)async{
    if(!addSurveyQuestionsValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _surveyQuestionsDal.updateSurveyQuestions(EditSurveyQuestionsDto(
        id: surveyQuestions.id,
        question: questionsCtrl.text,
      ));
      if (response.success) {
        await getAllSurveyQuestions();
        Get.back();
        clearFields();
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
  Future<void> deleteSurveyQuestions(int? questionId) async {
    if(questionId==null) return;
    try {
      isDeleteButtonLoading.value = true;
      final response = await _surveyQuestionsDal.deleteSurveyQuestions(id: questionId);
      if (response.success) {
        await getAllSurveyQuestions();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'questionDeletedSuccessfully'.tr, // Add translation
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
}
