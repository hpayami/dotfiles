import 'package:drov/models/products_models.dart';
import 'package:drov/pages/widgets/widgets.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services_ctrl.dart';
import 'package:get/get.dart';
import 'dart:io';

class ServicesPage extends GetView<ServicesCtrl> {
  const ServicesPage({super.key});

  Future<dynamic> _showAddServiceModal(BuildContext context) {
    controller.clearAddServiceFields();
    return showModalBottomSheet(
      context: context,
      barrierColor: context.darkBlue.withValues(alpha: 0.4),
      backgroundColor: context.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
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
            left: context.w(16),
            right: context.w(16),
            bottom: context.h(32),
          ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //region product image picker
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Obx(
                              () => GestureDetector(
                                onTap: () {
                                  controller.selectImage(ImageSource.gallery);
                                },
                                child: Container(
                                  height: context.w(180),
                                  width: context.w(150),
                                  decoration: BoxDecoration(
                                    color: context.superLightGray,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color:
                                          controller.addSelectedImage.value != null
                                              ? context.blue
                                      : controller.addServiceImageError.value !=
                                            null
                                              ? context.error
                                              : context.darkGray,
                                      width: 1,
                                    ),
                                  ),
                              child: controller.addSelectedImage.value != null
                                          ? ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: Image.file(
                                        File(
                                          controller.addSelectedImagePath.value,
                                        ),
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: double.infinity,
                                            ),
                                          )
                                          : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.add_photo_alternate,
                                                size: context.w(40),
                                          color:
                                              controller
                                                      .addServiceImageError
                                                      .value !=
                                                  null
                                              ? context.error
                                              : context.darkGray,
                                              ),
                                              SizedBox(height: context.h(8)),
                                              Text(
                                                'servicePageAddModalAddImage'.tr,
                                                style: TextStyle(
                                                  fontFamily: context.poppins,
                                            color:
                                                controller
                                                        .addServiceImageError
                                                        .value !=
                                                    null
                                                ? context.error
                                                : context.darkGray,
                                                  fontSize: context.fs(14),
                                                ),
                                              ),
                                            ],
                                          ),
                                ),
                              ),
                            ),
                            TextButton(
                          onPressed: () {
                                controller.selectImage(ImageSource.camera);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                              Icon(
                                Icons.camera_alt_outlined,
                                color: context.blue,
                                size: context.w(20),
                              ),
                              SizedBox(width: context.w(8)),
                                  Text(
                                    'takePhotoCamera'.tr,
                                    style: TextStyle(
                                      fontFamily: context.poppins,
                                      color: context.blue,
                                      fontSize: context.fs(14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  //endregion
                  //region product name
                  Padding(
                    padding: EdgeInsets.only(top: context.h(24)),
                child: Obx(
                  () => ShadInput(
                      controller: controller.addServiceNameCtrl,
                    placeholder: 'servicePageAddModalProductNameHint'.tr,
                    label: 'servicePageAddModalProductNameHeader'.tr,
                      errorText: controller.addServiceNameError.value,
                    backgroundColor: context.backgroundElevated,
                    borderColor: context.yellow.withValues(alpha: 0.3),
                    errorBorderColor: context.error,
                  ),
                ),
                  ),
                  //endregion
                  //region product description
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: controller.addServiceDescriptionCtrl,
                  placeholder: 'servicePageAddModalProductDescriptionHint'.tr,
                  label: 'servicePageAddModalProductDescriptionHeader'.tr,
                      keyboardType: TextInputType.multiline,
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ),
                  //endregion
                  //region product price
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: controller.addServicePriceCtrl,
                  placeholder: 'servicePageAddModalProductPriceHint'.tr,
                  label: 'servicePageAddModalProductPriceHeader'.tr,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ),
                  //endregion
                  //region product old price
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: controller.addServiceOldPriceCtrl,
                  placeholder: 'servicePageAddModalProductOldPriceHint'.tr,
                  label: 'servicePageAddModalProductOldPriceHeader'.tr,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ), //endregion
                  //region add button
                  Padding(
                padding: EdgeInsets.only(
                  top: context.h(56),
                  left: context.w(12),
                  right: context.w(12),
                ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                      child: ShadButton(
                            onPressed: () {
                              controller.addService();
                            },
                        isLoading: controller.isButtonLoading.value,
                        backgroundColor: context.yellow,
                        foregroundColor: context.black,
                        size: ButtonSize.lg,
                        child: Text(
                                        'servicePageAddModalButtonText'.tr,
                                        style: TextStyle(
                                          fontFamily: context.inter,
                            color: context.black,
                            fontWeight: FontWeight.w700,
                                          fontSize: context.fs(17),
                                      ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //endregion
                ],
              ),
            ),
          ),
    );
  }

  Future<dynamic> _showEditServiceModal(
    BuildContext context,
    ProductDto product,
  ) {
    final productsCtrl = Get.find<ServicesCtrl>();
    productsCtrl.populateEditFields(product);

    return showModalBottomSheet(
      context: context,
      barrierColor: context.darkBlue.withValues(alpha: 0.4),
      backgroundColor: context.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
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
            left: context.w(16),
            right: context.w(16),
            bottom: context.h(32),
          ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //region product image picker
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Obx(
                              () => GestureDetector(
                                onTap: () {
                                  productsCtrl.selectEditImage(ImageSource.gallery);
                                },
                                child: Container(
                                  height: context.w(180),
                                  width: context.w(150),
                                  decoration: BoxDecoration(
                                    color: context.superLightGray,
                                    borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color:
                                      productsCtrl.editSelectedImage.value !=
                                          null
                                      ? context.blue
                                      : context.darkGray,
                                  width: 1,
                                ),
                                  ),
                                  child:
                                      productsCtrl.editSelectedImage.value != null
                                          /// Show newly selected image
                                          ? ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: Image.file(
                                        File(
                                          productsCtrl
                                              .editSelectedImagePath
                                              .value,
                                        ),
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: double.infinity,
                                            ),
                                          )
                                          /// Show current product image if no new image is selected
                                          : (product.productImage?.filePath != null
                                              ? ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                                child: Image.network(
                                              filePrefix +
                                                  product
                                                      .productImage!
                                                      .filePath!,
                                                  fit: BoxFit.cover,
                                                  width: double.infinity,
                                                  height: double.infinity,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                    return const Center(
                                                      child: Icon(
                                                        Icons
                                                            .image_not_supported,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              )
                                              /// Show placeholder if no current image and no new image
                                              : Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                children: [
                                              Icon(
                                                Icons.add_photo_alternate,
                                                size: context.fs(40),
                                                color: context.darkGray,
                                              ),
                                                  SizedBox(height: context.h(8)),
                                                  Text(
                                                'servicePageAddModalAddImage'
                                                    .tr,
                                                style: TextStyle(
                                                  fontFamily: context.poppins,
                                                  color: context.darkGray,
                                                  fontSize: context.fs(14),
                                                ),
                                                  ),
                                                ],
                                              )),
                                ),
                              ),
                            ),
                            TextButton(
                          onPressed: () {
                                controller.selectEditImage(ImageSource.camera);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                              Icon(
                                Icons.camera_alt_outlined,
                                color: context.blue,
                                size: context.w(20),
                              ),
                              SizedBox(width: context.w(8)),
                                  Text(
                                    'takePhotoCamera'.tr,
                                    style: TextStyle(
                                      fontFamily: context.poppins,
                                      color: context.blue,
                                      fontSize: context.fs(14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  //endregion
                  //region product name
                  Padding(
                    padding: EdgeInsets.only(top: context.h(24)),
                child: Obx(
                  () => ShadInput(
                      controller: productsCtrl.editServiceNameCtrl,
                    placeholder: 'servicePageAddModalProductNameHint'.tr,
                    label: 'servicePageAddModalProductNameHeader'.tr,
                      errorText: controller.editServiceNameError.value,
                    backgroundColor: context.backgroundElevated,
                    borderColor: context.yellow.withValues(alpha: 0.3),
                    errorBorderColor: context.error,
                  ),
                ),
                  ),
                  //endregion
                  //region product description
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: productsCtrl.editServiceDescriptionCtrl,
                  placeholder: 'servicePageAddModalProductDescriptionHint'.tr,
                  label: 'servicePageAddModalProductDescriptionHeader'.tr,
                      keyboardType: TextInputType.multiline,
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ),
                  //endregion
                  //region product price
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: productsCtrl.editServicePriceCtrl,
                  placeholder: 'servicePageAddModalProductPriceHint'.tr,
                  label: 'servicePageAddModalProductPriceHeader'.tr,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ),
                  //endregion
                  //region product old price
                  Padding(
                    padding: EdgeInsets.only(top: context.h(12)),
                child: ShadInput(
                      controller: productsCtrl.editServiceOldPriceCtrl,
                  placeholder: 'servicePageAddModalProductOldPriceHint'.tr,
                  label: 'servicePageAddModalProductOldPriceHeader'.tr,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                    ),
                  ), //endregion
                  //region Delete and Edit buttons
                  Padding(
                padding: EdgeInsets.only(
                  top: context.h(56),
                  left: context.w(12),
                  right: context.w(12),
                ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Delete Button
                        Expanded(
                          flex: 1,
                      child: ShadButton(
                            onPressed: () {
                              productsCtrl.deleteService(product.id!);
                            },
                        isLoading: productsCtrl.isDeleteButtonLoading.value,
                              backgroundColor: context.error,
                              foregroundColor: context.white,
                        size: ButtonSize.lg,
                        child: Text(
                              'servicePageEditModalDeleteButtonText'.tr,
                              style: TextStyle(
                                fontFamily: context.inter,
                                color: context.white,
                            fontWeight: FontWeight.w700,
                                fontSize: context.fs(17),
                              ),
                        ),
                          ),
                        ),
                        SizedBox(width: context.w(24)),
                        // Edit/Save Button
                        Expanded(
                          flex: 1,
                      child: ShadButton(
                            onPressed: () {
                              productsCtrl.editService(product);
                            },
                        isLoading: productsCtrl.isButtonLoading.value,
                        backgroundColor: context.yellow,
                        foregroundColor: context.black,
                        size: ButtonSize.lg,
                        child: Text(
                                        'servicePageEditModalEditButtonText'.tr,
                                        style: TextStyle(
                                          fontFamily: context.inter,
                            color: context.black,
                            fontWeight: FontWeight.w700,
                                          fontSize: context.fs(17),
                                      ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //endregion
                ],
              ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171718),
      appBar: AppBar(
        backgroundColor: const Color(0xFF171718),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: context.textPrimary,
            size: context.w(20),
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'tabBarCampaigns'.tr,
          style: TextStyle(
            fontFamily: context.poppins,
            color: context.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: context.fs(20),
          ),
        ),
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(context.h(1)),
          child: Container(
            height: context.h(2),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [context.yellow, context.yellow.withValues(alpha: 0.5)],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'services_fab',
        onPressed: () {
          _showAddServiceModal(context);
        },
        backgroundColor: context.blue,
        foregroundColor: context.black,
        child: Icon(Icons.add, size: context.w(25)),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.allServices.isEmpty) {
          return Center(
            child: Text(
              'servicePageEmptyMessage'.tr,
              style: TextStyle(
                fontFamily: context.roboto,
                color: context.darkBlue,
                fontWeight: FontWeight.w500,
                fontSize: context.fs(17),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(context.w(8)),
          itemCount: controller.allServices.length,
          itemBuilder: (context, index) {
            final service = controller.allServices[index];
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 400 + (index * 80)),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, 40 * (1 - value)),
                  child: Opacity(
                    opacity: value,
                    child: Transform.scale(
                      scale: 0.9 + (value * 0.1),
                      child: child,
                    ),
                  ),
                );
              },
              child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                  ),
                  builder: (BuildContext context) {
                    return ServiceDetailsModal(
                      service: service,
                      deleteButtonLoading: controller.isDeleteButtonLoading,
                        onEditTap: () {
                        Get.back();
                        _showEditServiceModal(context, service);
                      },
                        onDeleteTap: () {
                        controller.deleteService(service.id!);
                      },
                    );
                  },
                );
              },
              child: ServiceCard(service: service),
              ),
            );
          },
        );
      }),
    );
  }
}
