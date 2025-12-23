import 'package:drov/models/products_models.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'products_ctrl.dart';
import 'package:get/get.dart';
import 'dart:io';

class ProductsPage extends GetView<ProductsCtrl> {
  const ProductsPage({super.key});

  Future<dynamic> _showAddProductModal(BuildContext context) {
    controller.clearAddProductFields();
    return showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: context.backgroundCard,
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
            left: context.w(16),
            right: context.w(16),
            bottom: context.h(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Container(
                  width: context.w(40),
                  height: context.h(4),
                  margin: EdgeInsets.only(bottom: context.h(16)),
                  decoration: BoxDecoration(
                    color: context.textSecondary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                'productPageAddModalTitle'.tr,
                style: TextStyle(
                  fontFamily: context.poppins,
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: context.fs(24),
                ),
              ),
              SizedBox(height: context.h(8)),
              Text(
                'productPageAddModalSubtitle'.tr,
                style: TextStyle(
                  fontFamily: context.roboto,
                  color: context.textSecondary,
                  fontSize: context.fs(14),
                ),
              ),
              SizedBox(height: context.h(24)),
              //region product image picker
              Center(
                child: Column(
                  children: [
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          controller.selectImage(ImageSource.gallery);
                        },
                        child: Container(
                          height: context.w(200),
                          width: context.w(200),
                          decoration: BoxDecoration(
                            color: context.backgroundElevated,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: controller.addSelectedImage.value != null
                                  ? context.yellow
                                  : controller.addProductImageError.value !=
                                        null
                                  ? context.error
                                  : context.textSecondary.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: controller.addSelectedImage.value != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.file(
                                        File(
                                          controller.addSelectedImagePath.value,
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned.fill(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            border: Border.all(
                                              color: context.yellow,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(context.w(16)),
                                      decoration: BoxDecoration(
                                        color: context.yellow.withValues(
                                          alpha: 0.1,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.add_photo_alternate,
                                        size: context.w(48),
                                        color:
                                            controller
                                                    .addProductImageError
                                                    .value !=
                                                null
                                            ? context.error
                                            : context.yellow,
                                      ),
                                    ),
                                    SizedBox(height: context.h(12)),
                                    Text(
                                      'productPageAddModalAddImage'.tr,
                                      style: TextStyle(
                                        fontFamily: context.poppins,
                                        color:
                                            controller
                                                    .addProductImageError
                                                    .value !=
                                                null
                                            ? context.error
                                            : context.textPrimary,
                                        fontSize: context.fs(14),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: context.h(16)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildImageSourceButton(
                          context,
                          icon: Icons.photo_library,
                          label: 'Gallery'.tr,
                          onTap: () {
                            controller.selectImage(ImageSource.gallery);
                          },
                        ),
                        SizedBox(width: context.w(16)),
                        _buildImageSourceButton(
                          context,
                          icon: Icons.camera_alt,
                          label: 'Camera'.tr,
                          onTap: () {
                            controller.selectImage(ImageSource.camera);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //endregion
              SizedBox(height: context.h(24)),
              //region product name
              Obx(
                () => ShadInput(
                  controller: controller.addProductNameCtrl,
                  placeholder: 'productPageAddModalProductNameHint'.tr,
                  label: 'productPageAddModalProductNameHeader'.tr,
                  errorText: controller.addProductNameError.value,
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                  errorBorderColor: context.error,
                ),
              ),
              //endregion
              SizedBox(height: context.h(16)),
              //region product description
              ShadInput(
                controller: controller.addProductDescriptionCtrl,
                placeholder: 'productPageAddModalProductDescriptionHint'.tr,
                label: 'productPageAddModalProductDescriptionHeader'.tr,
                keyboardType: TextInputType.multiline,
                backgroundColor: context.backgroundElevated,
                borderColor: context.yellow.withValues(alpha: 0.3),
              ),
              //endregion
              SizedBox(height: context.h(16)),
              //region product price
              ShadInput(
                controller: controller.addProductPriceCtrl,
                placeholder: 'productPageAddModalProductPriceHint'.tr,
                label: 'productPageAddModalProductPriceHeader'.tr,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                backgroundColor: context.backgroundElevated,
                borderColor: context.yellow.withValues(alpha: 0.3),
              ),
              //endregion
              SizedBox(height: context.h(32)),
              //region add button
              ShadButton(
                onPressed: () {
                  controller.addProduct();
                },
                width: double.infinity,
                size: ButtonSize.lg,
                isLoading: controller.isButtonLoading.value,
                backgroundColor: context.yellow,
                foregroundColor: context.black,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      color: context.black,
                      size: context.w(20),
                    ),
                    SizedBox(width: context.w(8)),
                    Text(
                      'productPageAddModalButtonText'.tr,
                      style: TextStyle(
                        fontFamily: context.poppins,
                        color: context.black,
                        fontWeight: FontWeight.w700,
                        fontSize: context.fs(18),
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

  Future<dynamic> _showEditProductModal(
    BuildContext context,
    ProductDto product,
  ) {
    final productsCtrl = Get.find<ProductsCtrl>();
    productsCtrl.populateEditFields(product);

    return showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: context.backgroundCard,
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
            left: context.w(16),
            right: context.w(16),
            bottom: context.h(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Container(
                  width: context.w(40),
                  height: context.h(4),
                  margin: EdgeInsets.only(bottom: context.h(16)),
                  decoration: BoxDecoration(
                    color: context.textSecondary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                'productPageEditModalTitle'.tr,
                style: TextStyle(
                  fontFamily: context.poppins,
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: context.fs(24),
                ),
              ),
              SizedBox(height: context.h(8)),
              Text(
                'productPageEditModalSubtitle'.tr,
                style: TextStyle(
                  fontFamily: context.roboto,
                  color: context.textSecondary,
                  fontSize: context.fs(14),
                ),
              ),
              SizedBox(height: context.h(24)),
              //region product image picker
              Center(
                child: Column(
                  children: [
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          productsCtrl.selectEditImage(ImageSource.gallery);
                        },
                        child: Container(
                          height: context.w(200),
                          width: context.w(200),
                          decoration: BoxDecoration(
                            color: context.backgroundElevated,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  productsCtrl.editSelectedImage.value != null
                                  ? context.yellow
                                  : context.textSecondary.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: productsCtrl.editSelectedImage.value != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.file(
                                        File(
                                          productsCtrl
                                              .editSelectedImagePath
                                              .value,
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned.fill(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            border: Border.all(
                                              color: context.yellow,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : product.productImage?.filePath != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Image.network(
                                    filePrefix +
                                        product.productImage!.filePath!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: context.backgroundElevated,
                                        child: Center(
                                          child: Icon(
                                            Icons.image_not_supported,
                                            size: context.w(48),
                                            color: context.textSecondary,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(context.w(16)),
                                      decoration: BoxDecoration(
                                        color: context.yellow.withValues(
                                          alpha: 0.1,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.add_photo_alternate,
                                        size: context.w(48),
                                        color: context.yellow,
                                      ),
                                    ),
                                    SizedBox(height: context.h(12)),
                                    Text(
                                      'productPageAddModalAddImage'.tr,
                                      style: TextStyle(
                                        fontFamily: context.poppins,
                                        color: context.textPrimary,
                                        fontSize: context.fs(14),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: context.h(16)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildImageSourceButton(
                          context,
                          icon: Icons.photo_library,
                          label: 'Gallery'.tr,
                          onTap: () {
                            productsCtrl.selectEditImage(ImageSource.gallery);
                          },
                        ),
                        SizedBox(width: context.w(16)),
                        _buildImageSourceButton(
                          context,
                          icon: Icons.camera_alt,
                          label: 'Camera'.tr,
                          onTap: () {
                            productsCtrl.selectEditImage(ImageSource.camera);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              //endregion
              SizedBox(height: context.h(24)),
              //region product name
              Obx(
                () => ShadInput(
                  controller: productsCtrl.editProductNameCtrl,
                  placeholder: 'productPageAddModalProductNameHint'.tr,
                  label: 'productPageAddModalProductNameHeader'.tr,
                  errorText: controller.editProductNameError.value,
                  backgroundColor: context.backgroundElevated,
                  borderColor: context.yellow.withValues(alpha: 0.3),
                  errorBorderColor: context.error,
                ),
              ),
              //endregion
              SizedBox(height: context.h(16)),
              //region product description
              ShadInput(
                controller: productsCtrl.editProductDescriptionCtrl,
                placeholder: 'productPageAddModalProductDescriptionHint'.tr,
                label: 'productPageAddModalProductDescriptionHeader'.tr,
                keyboardType: TextInputType.multiline,
                backgroundColor: context.backgroundElevated,
                borderColor: context.yellow.withValues(alpha: 0.3),
              ),
              //endregion
              SizedBox(height: context.h(16)),
              //region product price
              ShadInput(
                controller: productsCtrl.editProductPriceCtrl,
                placeholder: 'productPageAddModalProductPriceHint'.tr,
                label: 'productPageAddModalProductPriceHeader'.tr,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                backgroundColor: context.backgroundElevated,
                borderColor: context.yellow.withValues(alpha: 0.3),
              ),
              //endregion
              SizedBox(height: context.h(32)),
              //region Delete and Edit buttons
              Row(
                children: [
                  // Delete Button
                  Expanded(
                    child: ShadButton(
                      onPressed: () {
                        productsCtrl.deleteProduct(product.id!);
                      },
                      isLoading: productsCtrl.isDeleteButtonLoading.value,
                      backgroundColor: context.error,
                      foregroundColor: context.white,
                      size: ButtonSize.lg,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.delete_outline,
                            color: context.white,
                            size: context.w(20),
                          ),
                          SizedBox(width: context.w(8)),
                          Text(
                            'productPageEditModalDeleteButtonText'.tr,
                            style: TextStyle(
                              fontFamily: context.poppins,
                              color: context.white,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: context.w(12)),
                  // Edit/Save Button
                  Expanded(
                    child: ShadButton(
                      onPressed: () {
                        productsCtrl.editProduct(product);
                      },
                      isLoading: productsCtrl.isButtonLoading.value,
                      backgroundColor: context.yellow,
                      foregroundColor: context.black,
                      size: ButtonSize.lg,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.save_outlined,
                            color: context.black,
                            size: context.w(20),
                          ),
                          SizedBox(width: context.w(8)),
                          Text(
                            'productPageEditModalEditButtonText'.tr,
                            style: TextStyle(
                              fontFamily: context.poppins,
                              color: context.black,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: const Color(0xFF171718),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: context.textPrimary,
            size: context.w(20),
          ),
          onPressed: () => Get.back(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'KAMPANYALAR'.tr,
              style: TextStyle(
                fontFamily: context.poppins,
                color: context.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: context.fs(28),
                letterSpacing: -0.5,
              ),
            ),
            Obx(
              () => Text(
                '${controller.allProducts.length} ${'products.available'.tr}',
                style: TextStyle(
                  fontFamily: context.roboto,
                  color: context.textSecondary,
                  fontWeight: FontWeight.w400,
                  fontSize: context.fs(12),
                ),
              ),
            ),
          ],
        ),
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(context.h(1)),
          child: Container(
            height: context.h(1),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  context.yellow.withValues(alpha: 0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Container(
        margin: EdgeInsets.only(bottom: context.h(16)),
        child: FloatingActionButton.extended(
          heroTag: 'products_fab',
          onPressed: () {
            _showAddProductModal(context);
          },
          backgroundColor: context.yellow,
          foregroundColor: context.black,
          elevation: 8,
          icon: Container(
            padding: EdgeInsets.all(context.w(4)),
            decoration: BoxDecoration(
              color: context.black.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.add, size: context.w(20)),
          ),
          label: Text(
            'common.add'.tr.toUpperCase(),
            style: TextStyle(
              fontFamily: context.poppins,
              fontWeight: FontWeight.w700,
              fontSize: context.fs(14),
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LottieHelper.loadingAnimation(size: 120, color: context.yellow),
                SizedBox(height: context.h(24)),
                Text(
                  'common.loading'.tr,
                  style: TextStyle(
                    fontFamily: context.poppins,
                    color: context.textSecondary,
                    fontSize: context.fs(16),
                  ),
                ),
              ],
            ),
          );
        }

        if (controller.allProducts.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(context.w(32)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LottieHelper.emptyAnimation(size: 200),
                  SizedBox(height: context.h(32)),
                  Text(
                    'productPageEmptyMessage'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: context.poppins,
                      color: context.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: context.fs(20),
                    ),
                  ),
                  SizedBox(height: context.h(12)),
                  Text(
                    'empty.products'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: context.roboto,
                      color: context.textSecondary,
                      fontSize: context.fs(14),
                    ),
                  ),
                  SizedBox(height: context.h(32)),
                  ElevatedButton.icon(
                    onPressed: () {
                      _showAddProductModal(context);
                    },
                    icon: Icon(Icons.add, color: context.black),
                    label: Text(
                      'common.add'.tr,
                      style: TextStyle(
                        color: context.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.yellow,
                      foregroundColor: context.black,
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(32),
                        vertical: context.h(16),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Hero Section with gradient
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.only(
                  top: context.h(16),
                  left: context.w(16),
                  right: context.w(16),
                  bottom: context.h(8),
                ),
                padding: EdgeInsets.all(context.w(20)),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      context.yellow.withValues(alpha: 0.15),
                      context.yellow.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: context.yellow.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(context.w(12)),
                      decoration: BoxDecoration(
                        color: context.yellow.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.local_offer,
                        color: context.yellow,
                        size: context.w(28),
                      ),
                    ),
                    SizedBox(width: context.w(16)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'products.total'.tr,
                            style: TextStyle(
                              fontFamily: context.roboto,
                              color: context.textSecondary,
                              fontSize: context.fs(12),
                            ),
                          ),
                          SizedBox(height: context.h(4)),
                          Text(
                            '${controller.allProducts.length}',
                            style: TextStyle(
                              fontFamily: context.poppins,
                              color: context.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: context.fs(32),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(16),
                        vertical: context.h(8),
                      ),
                      decoration: BoxDecoration(
                        color: context.yellow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.trending_up,
                            color: context.black,
                            size: context.w(16),
                          ),
                          SizedBox(width: context.w(4)),
                          Text(
                            'Active'.tr,
                            style: TextStyle(
                              fontFamily: context.poppins,
                              color: context.black,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Products Grid
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                context.w(16),
                context.h(8),
                context.w(16),
                context.h(100),
              ),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: context.w(16),
                  mainAxisSpacing: context.h(16),
                  childAspectRatio: 0.72,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final product = controller.allProducts[index];
                  return _buildProductCard(context, product, index);
                }, childCount: controller.allProducts.length),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildImageSourceButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(20),
          vertical: context.h(12),
        ),
        decoration: BoxDecoration(
          color: context.backgroundElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: context.yellow.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: context.yellow, size: context.w(20)),
            SizedBox(width: context.w(8)),
            Text(
              label,
              style: TextStyle(
                fontFamily: context.poppins,
                color: context.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: context.fs(14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    ProductDto product,
    int index,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 60)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: Transform.scale(scale: 0.9 + (value * 0.1), child: child),
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          _showEditProductModal(context, product);
        },
        child: Container(
          decoration: BoxDecoration(
            color: context.backgroundCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: context.yellow.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Product Image
                Expanded(
                  flex: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Image with shimmer effect
                      Image.network(
                        filePrefix + (product.productImage?.filePath ?? ''),
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: context.backgroundElevated,
                            child: Center(
                              child: CircularProgressIndicator(
                                value:
                                    loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                    : null,
                                color: context.yellow,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  context.backgroundElevated,
                                  context.backgroundCard,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image_not_supported,
                                    size: context.w(48),
                                    color: context.textSecondary,
                                  ),
                                  SizedBox(height: context.h(8)),
                                  Text(
                                    'No Image'.tr,
                                    style: TextStyle(
                                      fontFamily: context.roboto,
                                      color: context.textSecondary,
                                      fontSize: context.fs(12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      // Gradient overlay for better text readability
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.7),
                              ],
                              stops: const [0.5, 1.0],
                            ),
                          ),
                        ),
                      ),
                      // Price badge with better design
                      if (product.price != null)
                        Positioned(
                          bottom: context.h(12),
                          right: context.w(12),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(14),
                              vertical: context.h(8),
                            ),
                            decoration: BoxDecoration(
                              color: context.yellow,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: context.yellow.withValues(alpha: 0.5),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${product.price!.toInt()}',
                                  style: TextStyle(
                                    fontFamily: context.poppins,
                                    color: context.black,
                                    fontWeight: FontWeight.w800,
                                    fontSize: context.fs(16),
                                  ),
                                ),
                                SizedBox(width: context.w(2)),
                                Text(
                                  '₺',
                                  style: TextStyle(
                                    fontFamily: context.poppins,
                                    color: context.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.fs(12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      // Edit indicator with pulse effect
                      Positioned(
                        top: context.h(10),
                        right: context.w(10),
                        child: Container(
                          padding: EdgeInsets.all(context.w(8)),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: context.yellow.withValues(alpha: 0.4),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.edit_rounded,
                            size: context.w(18),
                            color: context.yellow,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Product Info
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.all(context.w(16)),
                    decoration: BoxDecoration(color: context.backgroundCard),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Product Name
                        Text(
                          product.name ?? '-',
                          style: TextStyle(
                            fontFamily: context.poppins,
                            color: context.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: context.fs(16),
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: context.h(6)),
                        // Product Description
                        if (product.description != null &&
                            product.description!.isNotEmpty)
                          Expanded(
                            child: Text(
                              product.description!,
                              style: TextStyle(
                                fontFamily: context.roboto,
                                color: context.textSecondary,
                                fontSize: context.fs(12),
                                height: 1.4,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        else
                          const Spacer(),
                        // View details hint with animated arrow
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(10),
                            vertical: context.h(6),
                          ),
                          decoration: BoxDecoration(
                            color: context.yellow.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.touch_app,
                                size: context.w(12),
                                color: context.yellow,
                              ),
                              SizedBox(width: context.w(4)),
                              Text(
                                'Tap to edit'.tr,
                                style: TextStyle(
                                  fontFamily: context.poppins,
                                  color: context.yellow,
                                  fontSize: context.fs(10),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
