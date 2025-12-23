import 'package:drov/models/address_models.dart';
import 'package:drov/models/personnel_models.dart';
import 'package:drov/models/products_models.dart';
import 'package:drov/models/survey_questions_models.dart';
import 'package:drov/models/user_models.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final String hint;
  final String? svgAddress;
  final String? errorText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Color? backgroundColor;
  final Color? labelColor;
  final Color? textColor;
  final Color? svgColor;
  final int? maxLength;
  final int? maxLine;
  final int? minLine;
  final bool? enable;
  final IconData? sufffixIcon;
  final VoidCallback? onSufffixIconTap;
  final Color? iconColor;
  final bool? obscureText;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    required this.labelText,
    required this.controller,
    this.sufffixIcon,
    this.onSufffixIconTap,
    this.iconColor,
    this.obscureText,
    this.svgAddress,
    this.errorText,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.backgroundColor,
    this.labelColor,
    this.textColor,
    this.svgColor,
    this.maxLength,
    this.maxLine,
    this.minLine,
    this.enable,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.h(8)),
          child: Row(
            children: [
              if (svgAddress != null)
                SvgPicture.asset(
                  svgAddress!,
                  colorFilter: ColorFilter.mode(
                    svgColor ?? Color(0xff848484),
                    BlendMode.srcIn,
                  ),
                ),
              if (svgAddress != null) SizedBox(width: context.w(10)),
              Text(
                '$labelText :',
                style: TextStyle(
                  fontFamily: context.poppins,
                  color: labelColor ?? context.textSecondary,
                  fontWeight: FontWeight.w500,
                  fontSize: context.fs(15),
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor ?? context.backgroundCard,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            inputFormatters: inputFormatters,
            textAlignVertical: sufffixIcon != null
                ? TextAlignVertical.center
                : null,
            controller: controller,
            keyboardType: keyboardType,
            maxLength: maxLength,
            maxLines: maxLine,
            minLines: minLine,
            enabled: enable,
            obscureText: obscureText ?? false,
            style: TextStyle(
              color: textColor ?? context.textPrimary,
              fontFamily: context.poppins,
              fontSize: context.fs(15),
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: hint,
              hintStyle: TextStyle(
                fontWeight: FontWeight.w500,
                color: textColor ?? context.textTertiary,
                fontFamily: context.poppins,
                fontSize: context.fs(15),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: context.w(20)),
              border: InputBorder.none,
              suffixIcon: sufffixIcon != null
                  ? IconButton(
                      onPressed: onSufffixIconTap,
                      icon: Icon(
                        sufffixIcon,
                        color: iconColor ?? context.yellow,
                      ),
                    )
                  : null,
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: EdgeInsets.only(top: context.h(4)),
            child: Row(
              children: [
                SizedBox(width: context.w(12)),
                Expanded(
                  child: Text(
                    errorText!,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      fontFamily: context.poppins,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFD83D32),
                      fontSize: context.fs(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class CustomButtonLoading extends StatelessWidget {
  final Color? color;

  const CustomButtonLoading({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color ?? context.black, // Default to black for yellow buttons
      ),
    );
  }
}

class SocialLoginButton extends StatelessWidget {
  final String text;
  final Widget icon;
  final VoidCallback onPressed;

  const SocialLoginButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.backgroundCard,
        foregroundColor: context.textPrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: context.yellow.withOpacity(0.3), width: 1),
        ),
        padding: EdgeInsets.symmetric(vertical: context.h(16)),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                fontSize: context.fs(18),
                fontWeight: FontWeight.w500,
                fontFamily: context.inter,
              ),
            ),
          ),
          // Left-aligned icon
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: context.w(12)),
              child: icon,
            ),
          ),
        ],
      ),
    );
  }
}

class SimpleDropDownField<T extends BaseDTO> extends StatelessWidget {
  final T? selectedValue;
  final List<T> items;
  final void Function(T?)? onChanged;
  final IconData? icon;
  final String? svgIcon;
  final String? errorText;
  final TextStyle? textStyle;
  final String? labelText;
  final double? borderRadius;
  final Color? errorBorderColor;
  final Color? focusedBorderColor;
  final TextStyle? errorTextStyle;
  final TextStyle? labelTextStyle;
  final Color? backgroundColor;
  final Color? iconColor;

  const SimpleDropDownField({
    super.key,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
    this.icon,
    this.svgIcon,
    this.errorText,
    this.textStyle,
    this.labelText,
    this.borderRadius,
    this.errorBorderColor,
    this.focusedBorderColor,
    this.errorTextStyle,
    this.labelTextStyle,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.h(8)),
          child: Text(
            '$labelText :',
            style: TextStyle(
              fontFamily: context.poppins,
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: context.fs(15),
            ),
          ),
        ),
        Obx(
          () => DropdownButtonFormField(
            initialValue: selectedValue,
            icon: Icon(
              Icons.keyboard_arrow_down_sharp,
              color: iconColor ?? context.black,
            ),
            onChanged: onChanged,
            items: items.map<DropdownMenuItem<T>>((T value) {
              return DropdownMenuItem<T>(
                value: value,
                child: Text(value.name!),
              );
            }).toList(),
            style:
                textStyle ??
                TextStyle(
                  color: context.black,
                  fontWeight: FontWeight.w400,
                  fontSize: context.fs(14),
                ),
            decoration: InputDecoration(
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: errorBorderColor ?? context.error,
                ),
                borderRadius: BorderRadius.all(
                  Radius.circular(borderRadius ?? 8),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: focusedBorderColor ?? context.blue,
                ),
                borderRadius: BorderRadius.all(
                  Radius.circular(borderRadius ?? 8),
                ),
              ),
              enabledBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              error: errorText != null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            errorText!,
                            overflow: TextOverflow.visible,
                            style:
                                errorTextStyle ??
                                TextStyle(
                                  color: context.error,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ),
                      ],
                    )
                  : null,
              contentPadding: const EdgeInsets.only(left: 20),
              fillColor: backgroundColor ?? context.superLightGray,
              filled: true,
            ),
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final ProductDto product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFC7C7C7), // same light gray as selected tab
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.antiAlias, // so image respects the card radius
      child: Image.network(
        filePrefix + (product.productImage?.filePath ?? ''),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.asset('assets/pngs/sign_4020514.png', fit: BoxFit.cover);
        },
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final ProductDto service;

  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: context.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.name ?? '-',
                    style: TextStyle(
                      fontSize: context.fs(15),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (service.price != null)
                    Text(
                      service.price!.toInt().toString(),
                      style: TextStyle(
                        fontSize: context.fs(12),
                        color: context.darkGray,
                      ),
                    ),
                ],
              ),
            ),
            Icon(Icons.keyboard_arrow_down, size: context.fs(24)),
          ],
        ),
      ),
    );
  }
}

class ServiceDetailsModal extends StatelessWidget {
  final ProductDto service;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;
  final RxBool deleteButtonLoading;

  const ServiceDetailsModal({
    super.key,
    required this.service,
    required this.onEditTap,
    required this.onDeleteTap,
    required this.deleteButtonLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //region Header name
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  service.name ?? '-',
                  style: TextStyle(
                    color: context.black,
                    fontFamily: context.poppins,
                    fontSize: context.fs(18),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          //endregion
          //region Image
          if (service.productImage != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                filePrefix + (service.productImage?.filePath ?? ''),
                height: context.h(250),
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/pngs/sign_4020514.png',
                    height: context.h(150),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          if (service.productImage != null) SizedBox(height: context.h(16)),
          //endregion
          //region price
          if (service.price != null)
            Text(
              '${'priceInServiceDetailModal'.tr}  ${service.price!.toInt()}',
              style: TextStyle(
                color: context.darkBlue,
                fontFamily: context.inter,
                fontSize: context.fs(16),
                fontWeight: FontWeight.w500,
              ),
            ),
          const SizedBox(height: 16),
          //endregion
          //old price
          if (service.oldPrice != null)
            Padding(
              padding: EdgeInsets.only(top: context.h(4)),
              child: Text(
                '${'oldPriceInServiceDetailModal'.tr}  ${service.oldPrice!.toInt()}',
                style: TextStyle(
                  color: context.darkGray,
                  fontFamily: context.inter,
                  fontSize: context.fs(14),
                  fontWeight: FontWeight.w400,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ),
          //endregion
          const SizedBox(height: 16),
          //region description
          if (service.description != null)
            Text(
              '${'descriptionInServiceDetailModal'.tr}  ${service.description!}',
              style: TextStyle(
                color: context.darkGray,
                fontFamily: context.inter,
                fontSize: context.fs(14),
                fontWeight: FontWeight.w400,
              ),
            ),
          const SizedBox(height: 40),
          //endregion
          //region Delete and Edit buttons
          Padding(
            padding: EdgeInsets.only(
              top: context.h(32),
              left: context.w(12),
              right: context.w(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Delete Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onDeleteTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.error,
                      foregroundColor: context.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Obx(
                      () => deleteButtonLoading.value
                          ? CustomButtonLoading()
                          : Text(
                              'productPageEditModalDeleteButtonText'.tr,
                              style: TextStyle(
                                fontFamily: context.inter,
                                color: context.white,
                                fontWeight: FontWeight.w500,
                                fontSize: context.fs(17),
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(width: context.w(24)),
                // Edit/Save Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onEditTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.blue,
                      foregroundColor: context.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Text(
                      'productPageEditModalEditButtonText'.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: context.black,
                        fontWeight: FontWeight.w500,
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
    );
  }
}

class AddressCard extends StatelessWidget {
  final AddressDto address;

  const AddressCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: context.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${address.country?.name ?? ''} / ${address.state?.name ?? ''} / ${address.town?.name ?? ''}',
                    style: TextStyle(
                      fontSize: context.fs(15),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (address.addressLine != null)
                    Text(
                      address.addressLine!,
                      style: TextStyle(
                        fontSize: context.fs(12),
                        color: context.darkGray,
                      ),
                    ),
                ],
              ),
            ),
            Icon(Icons.keyboard_arrow_down, size: context.fs(24)),
          ],
        ),
      ),
    );
  }
}

class AddressDetailsModal extends StatelessWidget {
  final AddressDto address;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;
  final RxBool deleteButtonLoading;

  const AddressDetailsModal({
    super.key,
    required this.address,
    required this.onEditTap,
    required this.onDeleteTap,
    required this.deleteButtonLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //region Header with location path
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${address.country?.name ?? 'N/A'.tr} / ${address.state?.name ?? 'N/A'.tr} / ${address.town?.name ?? 'N/A'.tr}',
                  style: TextStyle(
                    color: context.black,
                    fontFamily: context.poppins,
                    fontSize: context.fs(18),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          //endregion
          //region Address Line
          if (address.addressLine != null)
            Text(
              address.addressLine!,
              style: TextStyle(
                color: context.darkBlue,
                fontFamily: context.inter,
                fontSize: context.fs(16),
                fontWeight: FontWeight.w500,
              ),
            ),
          const SizedBox(height: 8),
          //endregion
          //region Phone Number
          if (address.phoneNumber != null)
            Text(
              '${'phoneInAddressDetailModal'.tr}  ${address.phoneNumber!}',
              style: TextStyle(
                color: context.darkGray,
                fontFamily: context.inter,
                fontSize: context.fs(14),
                fontWeight: FontWeight.w400,
              ),
            ),
          const SizedBox(height: 8),
          //endregion
          //region Map View
          if (address.latitude != null && address.longitude != null)
            SizedBox(
              height: 300, // Adjust height as needed
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: LatLng(address.latitude!, address.longitude!),
                  initialZoom: 15,
                  maxZoom: 18.0,
                  minZoom: 5.0,
                  interactionOptions: const InteractionOptions(
                    flags:
                        InteractiveFlag.all &
                        ~InteractiveFlag
                            .rotate, // Disable rotation for simplicity
                  ),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.qrsoft.drov',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        width: 80.0,
                        height: 80.0,
                        point: LatLng(address.latitude!, address.longitude!),
                        child: const Icon(
                          Icons.location_on,
                          size: 40.0,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          if (address.latitude != null && address.longitude != null)
            const SizedBox(height: 16),
          //endregion
          //region Delete and Edit buttons
          Padding(
            padding: EdgeInsets.only(
              top: context.h(32),
              left: context.w(12),
              right: context.w(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Delete Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onDeleteTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.error,
                      foregroundColor: context.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Obx(
                      () => deleteButtonLoading.value
                          ? CustomButtonLoading()
                          : Text(
                              'productPageEditModalDeleteButtonText'.tr,
                              style: TextStyle(
                                fontFamily: context.inter,
                                color: context.white,
                                fontWeight: FontWeight.w500,
                                fontSize: context.fs(17),
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(width: context.w(24)),
                // Edit/Save Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onEditTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.blue,
                      foregroundColor: context.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Text(
                      'productPageEditModalEditButtonText'.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: context.black,
                        fontWeight: FontWeight.w500,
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
    );
  }
}

class PersonnelCard extends StatelessWidget {
  final PersonnelDto personnel;

  const PersonnelCard({super.key, required this.personnel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFC7C7C7),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: EdgeInsets.all(context.w(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //region Personnel Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                filePrefix + (personnel.profilePath ?? ''),
                height: context.h(150),
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/pngs/sign_4020514.png',
                    height: context.h(150),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            SizedBox(height: context.h(8)),
            //endregion
            // region Personnel Name
            Text(
              personnel.fullName ?? '',
              style: TextStyle(
                fontFamily: context.roboto,
                color: context.black,
                fontWeight: FontWeight.w500,
                fontSize: context.fs(16),
              ),
            ),
            SizedBox(height: context.h(8)),
            //endregion
            // region Personnel Rate
            Text(
              '${'rateInPersonnelCard'.tr} ${personnel.rate == -1 ? 'noRateYetPersonnelCard'.tr : personnel.rate?.toString() ?? ''}',
              style: TextStyle(
                fontFamily: context.roboto,
                color: context.black,
                fontWeight: FontWeight.w500,
                fontSize: context.fs(16),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: context.h(8)),
            //endregion
            //region Product Description
            Text(
              personnel.description ?? '',
              style: TextStyle(
                fontFamily: context.inter,
                color: context.darkGray,
                fontWeight: FontWeight.w400,
                fontSize: context.fs(13),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            //endregion
          ],
        ),
      ),
    );
  }
}

class SurveyQuestionsCard extends StatelessWidget {
  final SurveyQuestionsDto question;

  const SurveyQuestionsCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: context.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                question.question ?? '',
                style: TextStyle(
                  fontSize: context.fs(15),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Row(
              children: [
                if (question.rate != null && question.rate != 0)
                  Padding(
                    padding: EdgeInsets.only(right: 8.0),
                    child: Text(
                      question.rate!.toString(),
                      style: TextStyle(
                        fontSize: context.fs(16),
                        color: context.blue,
                      ),
                    ),
                  ),
                Icon(Icons.keyboard_arrow_down, size: context.fs(24)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SurveyQuestionsDetailsModal extends StatelessWidget {
  final SurveyQuestionsDto question;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;
  final RxBool deleteButtonLoading;

  const SurveyQuestionsDetailsModal({
    super.key,
    required this.question,
    required this.onEditTap,
    required this.onDeleteTap,
    required this.deleteButtonLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //region Question
          if (question.question != null)
            Text(
              question.question!,
              style: TextStyle(
                color: context.darkBlue,
                fontFamily: context.inter,
                fontSize: context.fs(16),
                fontWeight: FontWeight.w500,
              ),
            ),
          const SizedBox(height: 8),
          //endregion
          //region Slider
          if (question.rate != null && question.rate != 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'rateInSurveyQuestionsDetailModal'.tr,
                      style: TextStyle(
                        color: context.darkGray,
                        fontFamily: context.inter,
                        fontSize: context.fs(14),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      question.rate!.toString(),
                      style: TextStyle(
                        color: context.darkBlue,
                        fontFamily: context.inter,
                        fontSize: context.fs(18),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: context.h(16),
                    bottom: context.h(4),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final maxCount = 10;
                      final barWidth =
                          (question.rate ?? 0) /
                          maxCount *
                          constraints.maxWidth;
                      return Stack(
                        children: [
                          Container(
                            width: constraints.maxWidth,
                            height: context.h(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.lightGray,
                            ),
                          ),
                          // Foreground bar (based on count)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            width: barWidth,
                            height: context.h(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF007BFF), // Blue
                                  Color(0xFF9C27B0), // Purple
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 6,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '0',
                      style: TextStyle(fontSize: 12, color: Colors.black),
                    ),
                    const Spacer(),
                    const Text(
                      '10',
                      style: TextStyle(fontSize: 12, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          if (question.rate == 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'rateInSurveyQuestionsDetailModal'.tr,
                      style: TextStyle(
                        color: context.darkGray,
                        fontFamily: context.inter,
                        fontSize: context.fs(14),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      'noRatingYet'.tr,
                      style: TextStyle(
                        color: context.darkBlue,
                        fontFamily: context.inter,
                        fontSize: context.fs(18),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          const SizedBox(height: 8),
          //endregion
          //region Delete and Edit buttons
          Padding(
            padding: EdgeInsets.only(
              top: context.h(32),
              left: context.w(12),
              right: context.w(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Delete Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onDeleteTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.error,
                      foregroundColor: context.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Obx(
                      () => deleteButtonLoading.value
                          ? CustomButtonLoading()
                          : Text(
                              'productPageEditModalDeleteButtonText'.tr,
                              style: TextStyle(
                                fontFamily: context.inter,
                                color: context.white,
                                fontWeight: FontWeight.w500,
                                fontSize: context.fs(17),
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(width: context.w(24)),
                // Edit/Save Button
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: () {
                      onEditTap();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.blue,
                      foregroundColor: context.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(vertical: context.h(12)),
                    ),
                    child: Text(
                      'productPageEditModalEditButtonText'.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: context.black,
                        fontWeight: FontWeight.w500,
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
    );
  }
}

class StatisticCard extends StatelessWidget {
  final StatisticDTO statistic;
  final bool hasDetail;
  final VoidCallback? onTap;

  const StatisticCard({
    super.key,
    required this.statistic,
    required this.hasDetail,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        color: hasDetail ? Color.fromRGBO(173, 216, 230, 0.95) : context.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        shadowColor: hasDetail ? context.blue : null,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Text(
                statistic.title?.tr ?? 'Unknown'.tr,
                style: TextStyle(
                  color: context.darkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${statistic.count ?? 0}',
                    style: TextStyle(
                      color: context.blue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (hasDetail) SizedBox(width: context.w(24)),
                  if (hasDetail)
                    Icon(
                      Icons.keyboard_arrow_right_outlined,
                      size: context.fs(28),
                      color: context.darkBlue,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
