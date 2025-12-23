import 'package:drov/models/survey_questions_models.dart';
import 'package:drov/pages/widgets/widgets.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'survey_questions_ctrl.dart';
import 'package:get/get.dart';

class SurveyQuestionsPage extends GetView<SurveyQuestionsCtrl> {
  const SurveyQuestionsPage({super.key});

  Future<dynamic> _showAddQuestionModal(BuildContext context) {
    controller.clearFields();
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
                  'surveyPageAddModalTitle'.tr,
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
                  label: 'surveyPageAddModalQuestionHeader'.tr,
                  controller: controller.questionsCtrl,
                  errorText: controller.addQuestionError.value,
                  maxLines: 3,
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addressesPageAddModalButtonText'.tr,
                  onPressed: () => controller.addSurveyQuestion(),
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

  Future<dynamic> _showEditQuestionModal(
    BuildContext context,
    SurveyQuestionsDto question,
  ) {
    controller.clearFields();
    controller.populateEditFields(question);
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
                  'surveyPageEditModalTitle'.tr,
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
                  label: 'surveyPageAddModalQuestionHeader'.tr,
                  controller: controller.questionsCtrl,
                  errorText: controller.addQuestionError.value,
                  maxLines: 3,
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addressesPageEditModalButtonText'.tr,
                  onPressed: () => controller.editSurveyQuestions(question),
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

  Widget _buildModalInputField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    String? errorText,
    int? maxLines,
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
          constraints: BoxConstraints(minHeight: context.h(48)),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: errorText != null
                ? Border.all(color: context.error, width: 1)
                : null,
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines ?? 1,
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
                    color: const Color(0xFFB4B4B4),
                  ),
                )
              : Text(
                  text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isLoading ? const Color(0xFFB4B4B4) : Colors.white,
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
                      'tabBarSurveyQuestions'.tr,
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
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(color: context.yellow),
                );
              }

              if (controller.allSurveyQuestions.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(context.w(32)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LottieHelper.emptyAnimation(size: 200),
                        SizedBox(height: context.h(32)),
                        Text(
                          'surveyQuestionPageEmptyMessage'.tr,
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
                          'empty.survey'.tr,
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
                          onPressed: () => _showAddQuestionModal(context),
                          isLoading: false,
                          backgroundColor: context.yellow,
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.all(context.w(24)),
                itemCount: controller.allSurveyQuestions.length,
                itemBuilder: (context, index) {
                  final question = controller.allSurveyQuestions[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: context.h(12)),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 350 + (index * 70)),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, child) {
                        return Transform.translate(
                          offset: Offset(0, 35 * (1 - value)),
                          child: Opacity(
                            opacity: value,
                            child: Transform.scale(
                              scale: 0.92 + (value * 0.08),
                              child: child,
                            ),
                          ),
                        );
                      },
                      child: _buildSurveyCard(context, question),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'survey_fab',
        onPressed: () => _showAddQuestionModal(context),
        backgroundColor: context.yellow,
        foregroundColor: Colors.white,
        icon: Icon(Icons.add, size: context.w(20)),
        label: Text(
          'common.add'.tr,
          style: TextStyle(
            fontFamily: context.inter,
            fontWeight: FontWeight.w600,
            fontSize: context.fs(14),
          ),
        ),
      ),
    );
  }

  Widget _buildSurveyCard(BuildContext context, SurveyQuestionsDto question) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (BuildContext context) {
            return SurveyQuestionsDetailsModal(
              question: question,
              deleteButtonLoading: controller.isDeleteButtonLoading,
              onEditTap: () {
                Get.back();
                _showEditQuestionModal(context, question);
              },
              onDeleteTap: () {
                controller.deleteSurveyQuestions(question.id);
              },
            );
          },
        );
      },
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
                color: context.yellow.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.quiz,
                color: context.yellow,
                size: context.w(24),
              ),
            ),
            SizedBox(width: context.w(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.question ?? '-',
                    style: TextStyle(
                      fontFamily: context.poppins,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: context.fs(16),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (question.rate != null && question.rate != 0) ...[
                    SizedBox(height: context.h(4)),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: context.yellow,
                          size: context.w(16),
                        ),
                        SizedBox(width: context.w(4)),
                        Text(
                          '${question.rate} / 10',
                          style: TextStyle(
                            fontFamily: context.roboto,
                            color: context.yellow,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(14),
                          ),
                        ),
                      ],
                    ),
                  ],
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
    );
  }
}
