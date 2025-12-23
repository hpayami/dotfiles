import 'package:drov/models/products_models.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'productPageAddModalTitle'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: context.fs(16),
                  fontFamily: context.inter,
                  fontWeight: FontWeight.w600,
                  height: 1.70,
                ),
              ),
              SizedBox(height: context.h(24)),
              // Product Image Picker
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
                            color: const Color(0xFFF8F8F8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: controller.addSelectedImage.value != null
                                  ? context.yellow
                                  : controller.addProductImageError.value !=
                                        null
                                  ? context.error
                                  : context.yellow.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: controller.addSelectedImage.value != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    File(controller.addSelectedImagePath.value),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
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
                                    SizedBox(height: context.h(12)),
                                    Text(
                                      'productPageAddModalAddImage'.tr,
                                      style: TextStyle(
                                        fontFamily: context.inter,
                                        color:
                                            controller
                                                    .addProductImageError
                                                    .value !=
                                                null
                                            ? context.error
                                            : Colors.black,
                                        fontSize: context.fs(14),
                                        fontWeight: FontWeight.w400,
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
                          onTap: () =>
                              controller.selectImage(ImageSource.gallery),
                        ),
                        SizedBox(width: context.w(16)),
                        _buildImageSourceButton(
                          context,
                          icon: Icons.camera_alt,
                          label: 'Camera'.tr,
                          onTap: () =>
                              controller.selectImage(ImageSource.camera),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.h(24)),
              // Product Name
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductNameHeader'.tr,
                controller: controller.addProductNameCtrl,
                errorText: controller.addProductNameError.value,
              ),
              SizedBox(height: context.h(24)),
              // Product Description
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductDescriptionHeader'.tr,
                controller: controller.addProductDescriptionCtrl,
                maxLines: 3,
              ),
              SizedBox(height: context.h(24)),
              // Product Price
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductPriceHeader'.tr,
                controller: controller.addProductPriceCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              SizedBox(height: context.h(32)),
              // Add Button
              _buildModalButton(
                context,
                text: 'productPageAddModalButtonText'.tr,
                onPressed: () => controller.addProduct(),
                isLoading: controller.isButtonLoading.value,
                backgroundColor: context.yellow,
              ),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'productPageEditModalTitle'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: context.fs(16),
                  fontFamily: context.inter,
                  fontWeight: FontWeight.w600,
                  height: 1.70,
                ),
              ),
              SizedBox(height: context.h(24)),
              // Product Image Picker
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
                            color: const Color(0xFFF8F8F8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color:
                                  productsCtrl.editSelectedImage.value != null
                                  ? context.yellow
                                  : context.yellow.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: productsCtrl.editSelectedImage.value != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    File(
                                      productsCtrl.editSelectedImagePath.value,
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : product.productImage?.filePath != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.network(
                                    filePrefix +
                                        product.productImage!.filePath!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: const Color(0xFFF8F8F8),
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
                                    Icon(
                                      Icons.add_photo_alternate,
                                      size: context.w(48),
                                      color: context.yellow,
                                    ),
                                    SizedBox(height: context.h(12)),
                                    Text(
                                      'productPageAddModalAddImage'.tr,
                                      style: TextStyle(
                                        fontFamily: context.inter,
                                        color: Colors.black,
                                        fontSize: context.fs(14),
                                        fontWeight: FontWeight.w400,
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
                          onTap: () =>
                              productsCtrl.selectEditImage(ImageSource.gallery),
                        ),
                        SizedBox(width: context.w(16)),
                        _buildImageSourceButton(
                          context,
                          icon: Icons.camera_alt,
                          label: 'Camera'.tr,
                          onTap: () =>
                              productsCtrl.selectEditImage(ImageSource.camera),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.h(24)),
              // Product Name
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductNameHeader'.tr,
                controller: productsCtrl.editProductNameCtrl,
                errorText: controller.editProductNameError.value,
              ),
              SizedBox(height: context.h(24)),
              // Product Description
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductDescriptionHeader'.tr,
                controller: productsCtrl.editProductDescriptionCtrl,
                maxLines: 3,
              ),
              SizedBox(height: context.h(24)),
              // Product Price
              _buildModalInputField(
                context,
                label: 'productPageAddModalProductPriceHeader'.tr,
                controller: productsCtrl.editProductPriceCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              SizedBox(height: context.h(32)),
              // Delete and Edit Buttons
              Row(
                children: [
                  Expanded(
                    child: _buildModalButton(
                      context,
                      text: 'productPageEditModalDeleteButtonText'.tr,
                      onPressed: () => productsCtrl.deleteProduct(product.id!),
                      isLoading: productsCtrl.isDeleteButtonLoading.value,
                      backgroundColor: context.error,
                      textColor: Colors.white,
                    ),
                  ),
                  SizedBox(width: context.w(12)),
                  Expanded(
                    child: _buildModalButton(
                      context,
                      text: 'productPageEditModalEditButtonText'.tr,
                      onPressed: () => productsCtrl.editProduct(product),
                      isLoading: productsCtrl.isButtonLoading.value,
                      backgroundColor: context.yellow,
                    ),
                  ),
                ],
              ),
            ],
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
    TextInputType? keyboardType,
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
            keyboardType: keyboardType,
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
    Color? textColor,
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
                    color: textColor ?? const Color(0xFFB4B4B4),
                  ),
                )
              : Text(
                  text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isLoading
                        ? const Color(0xFFB4B4B4)
                        : (textColor ?? Colors.white),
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
          color: const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.circular(8),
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
                fontFamily: context.inter,
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: context.fs(14),
              ),
            ),
          ],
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
                    child: Column(
                      children: [
                        Text(
                          'KAMPANYALAR'.tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: context.fs(16),
                            fontFamily: context.inter,
                            fontWeight: FontWeight.w500,
                            height: 1.70,
                          ),
                        ),
                        Obx(
                          () => Text(
                            '${controller.allProducts.length} ${'products.available'.tr}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: context.fs(12),
                              fontFamily: context.inter,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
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
                            color: Colors.black,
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
                        _buildModalButton(
                          context,
                          text: 'common.add'.tr,
                          onPressed: () => _showAddProductModal(context),
                          isLoading: false,
                          backgroundColor: context.yellow,
                        ),
                      ],
                    ),
                  ),
                );
              }

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Hero Section
                  SliverToBoxAdapter(
                    child: Container(
                      margin: EdgeInsets.all(context.w(24)),
                      padding: EdgeInsets.all(context.w(20)),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F8F8),
                        borderRadius: BorderRadius.circular(8),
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
                                    fontFamily: context.inter,
                                    color: context.textSecondary,
                                    fontSize: context.fs(12),
                                  ),
                                ),
                                SizedBox(height: context.h(4)),
                                Text(
                                  '${controller.allProducts.length}',
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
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
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.trending_up,
                                  color: Colors.white,
                                  size: context.w(16),
                                ),
                                SizedBox(width: context.w(4)),
                                Text(
                                  'Active'.tr,
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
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
                      context.w(24),
                      context.h(0),
                      context.w(24),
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
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'products_fab',
        onPressed: () => _showAddProductModal(context),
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
        onTap: () => _showEditProductModal(context, product),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: context.yellow.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Product Image
                Expanded(
                  flex: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        filePrefix + (product.productImage?.filePath ?? ''),
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: const Color(0xFFF8F8F8),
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
                            color: const Color(0xFFF8F8F8),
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
                                      fontFamily: context.inter,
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
                      // Price badge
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
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${product.price!.toInt()}',
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.fs(16),
                                  ),
                                ),
                                SizedBox(width: context.w(2)),
                                Text(
                                  '₺',
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.fs(12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      // Edit indicator
                      Positioned(
                        top: context.h(10),
                        right: context.w(10),
                        child: Container(
                          padding: EdgeInsets.all(context.w(8)),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            shape: BoxShape.circle,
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
                    decoration: const BoxDecoration(color: Color(0xFFF8F8F8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          product.name ?? '-',
                          style: TextStyle(
                            fontFamily: context.inter,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(16),
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: context.h(6)),
                        if (product.description != null &&
                            product.description!.isNotEmpty)
                          Expanded(
                            child: Text(
                              product.description!,
                              style: TextStyle(
                                fontFamily: context.inter,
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
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(10),
                            vertical: context.h(6),
                          ),
                          decoration: BoxDecoration(
                            color: context.yellow.withValues(alpha: 0.2),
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
                                  fontFamily: context.inter,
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
