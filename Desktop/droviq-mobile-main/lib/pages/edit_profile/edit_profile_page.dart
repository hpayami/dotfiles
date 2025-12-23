import 'package:drov/models/address_models.dart';
import 'package:drov/pages/edit_profile/edit_profile_ctrl.dart';
import 'package:drov/pages/widgets/widgets.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends GetView<EditProfileCtrl> {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: CircularProgressIndicator(color: context.yellow))
            : Column(
                children: [
                  // Header with "Profile Setting"
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).padding.top,
                      bottom: context.h(16),
                    ),
                    decoration: BoxDecoration(color: context.yellow),
                    child: Stack(
                      children: [
                        // Back button
                        Positioned(
                          left: context.w(16),
                          top: context.h(16),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () => Get.back(),
                          ),
                        ),
                        // Title
                        Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: context.h(16)),
                            child: Text(
                              'Profile Setting',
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
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: context.w(24)),
                      child: Column(
                        children: controller.justEdit == 'generalInfo'
                            ? [
                                SizedBox(height: context.h(40)),
                                // Profile Picture Section
                                _buildProfilePicture(context),
                                SizedBox(height: context.h(40)),
                                // Name Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageNameHeader'.tr,
                                  controller: controller.nameCtrl,
                                  errorText: controller.nameError.value,
                                ),
                                SizedBox(height: context.h(24)),
                                // Surname Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageSurNameHeader'.tr,
                                  controller: controller.surnameCtrl,
                                  errorText: controller.surnameError.value,
                                ),
                                SizedBox(height: context.h(24)),
                                // Phone Number Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePagePhoneHeader'.tr,
                                  controller: controller.phoneNumberCtrl,
                                  errorText: controller.phoneNumberError.value,
                                  keyboardType: TextInputType.phone,
                                ),
                                SizedBox(height: context.h(24)),
                                // Email Field (if available)
                                if (controller
                                        .homeCtrl
                                        .userProfile
                                        .value
                                        ?.email !=
                                    null)
                                  _buildReadOnlyField(
                                    context,
                                    label: 'Email Address',
                                    value:
                                        controller
                                            .homeCtrl
                                            .userProfile
                                            .value
                                            ?.email ??
                                        '',
                                  ),
                                if (controller
                                        .homeCtrl
                                        .userProfile
                                        .value
                                        ?.email !=
                                    null)
                                  SizedBox(height: context.h(24)),
                                // Citizen Number Field
                                _buildInputField(
                                  context,
                                  label:
                                      'editProfilePageCitizenNumberHeader'.tr,
                                  controller: controller.citizenNumberCtrl,
                                  keyboardType: TextInputType.number,
                                ),
                                SizedBox(height: context.h(24)),
                                // Salon Name Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageSalonNameHeader'.tr,
                                  controller: controller.salonNameCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                // Address Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageAddressHeader'.tr,
                                  controller: controller.addressCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                // WiFi Password Field
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageWiFiPassHeader'.tr,
                                  controller: controller.wifiPassCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                // Country Dropdown
                                _buildDropdownField<CountryDto>(
                                  context,
                                  label: 'editProfilePageCountryHeader'.tr,
                                  selectedValue:
                                      controller.selectedCountry.value,
                                  items: controller.countries,
                                  onChanged: (value) {
                                    if (value != null) {
                                      controller.setCountryField(value);
                                    }
                                  },
                                  errorText: controller.countryError.value,
                                ),
                                SizedBox(height: context.h(24)),
                                // State Dropdown
                                _buildDropdownField<StateDto>(
                                  context,
                                  label: 'editProfilePageStateHeader'.tr,
                                  selectedValue: controller.selectedState.value,
                                  items: controller.states,
                                  onChanged: (value) {
                                    if (value != null) {
                                      controller.setStateField(value);
                                    }
                                  },
                                  errorText: controller.stateError.value,
                                ),
                                SizedBox(height: context.h(24)),
                                // Town Dropdown
                                _buildDropdownField<TownDto>(
                                  context,
                                  label: 'editProfilePageTownHeader'.tr,
                                  selectedValue: controller.selectedTown.value,
                                  items: controller.towns,
                                  onChanged: (value) {
                                    if (value != null) {
                                      controller.setTownField(value);
                                    }
                                  },
                                  errorText: controller.townError.value,
                                ),
                                SizedBox(height: context.h(40)),
                              ]
                            : [
                                SizedBox(height: context.h(24)),
                                // Working Hours Fields
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageMondayHeader'.tr,
                                  controller: controller.mondayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageTuesdayHeader'.tr,
                                  controller: controller.tuesdayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageWednesdayHeader'.tr,
                                  controller: controller.wednesdayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageThursdayHeader'.tr,
                                  controller: controller.thursdayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageFridayHeader'.tr,
                                  controller: controller.fridayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageSaturdayHeader'.tr,
                                  controller: controller.saturdayCtrl,
                                ),
                                SizedBox(height: context.h(24)),
                                _buildInputField(
                                  context,
                                  label: 'editProfilePageSundayHeader'.tr,
                                  controller: controller.sundayCtrl,
                                ),
                                SizedBox(height: context.h(40)),
                              ],
                      ),
                    ),
                  ),
                  // Save Button
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.w(24)),
                    child: GestureDetector(
                      onTap: controller.isButtonLoading.value
                          ? null
                          : () {
                              controller.editProfile();
                            },
                      child: Container(
                        width: double.infinity,
                        height: context.h(56),
                        decoration: BoxDecoration(
                          color: controller.isButtonLoading.value
                              ? const Color(0xFFF2F2F2)
                              : context.yellow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: controller.isButtonLoading.value
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: const Color(0xFFB4B4B4),
                                  ),
                                )
                              : Text(
                                  'editProfilePageButtonText'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: controller.isButtonLoading.value
                                        ? const Color(0xFFB4B4B4)
                                        : Colors.white,
                                    fontSize: context.fs(16),
                                    fontFamily: context.inter,
                                    fontWeight: FontWeight.w600,
                                    height: 1.70,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildProfilePicture(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Profile Picture Container
        Container(
          width: context.w(97),
          height: context.w(97),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: Obx(
              () => controller.selectedImagePath.value.isNotEmpty
                  ? Image.file(
                      File(controller.selectedImagePath.value),
                      fit: BoxFit.cover,
                    )
                  : FadeInImage.assetNetwork(
                      placeholder: 'assets/pngs/profile_place_holder.png',
                      image:
                          filePrefix +
                          (controller.homeCtrl.userProfile.value?.profilePath ??
                              ''),
                      fit: BoxFit.cover,
                      imageErrorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          'assets/pngs/profile_place_holder.png',
                          fit: BoxFit.cover,
                        );
                      },
                    ),
            ),
          ),
        ),
        // Edit Button Overlay
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: () => _showImagePickerOptions(context),
            child: Container(
              width: context.w(40),
              height: context.w(40),
              decoration: BoxDecoration(
                color: context.yellow,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: context.w(24),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(context.w(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_library, color: context.yellow),
              title: Text('editProfilePageChangeProfilePicture'.tr),
              onTap: () {
                Get.back();
                controller.selectImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt, color: context.yellow),
              title: Text('takePhotoCamera'.tr),
              onTap: () {
                Get.back();
                controller.selectImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    String? errorText,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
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
        // Input Container
        Container(
          width: double.infinity,
          height: context.h(48),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: errorText != null
                ? Border.all(color: context.error, width: 1)
                : null,
          ),
          child: TextField(
            controller: controller,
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

  Widget _buildReadOnlyField(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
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
        // Read-only Container
        Container(
          width: double.infinity,
          height: context.h(48),
          padding: EdgeInsets.symmetric(
            horizontal: context.w(16),
            vertical: context.h(11),
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.black,
                fontSize: context.fs(16),
                fontFamily: context.inter,
                fontWeight: FontWeight.w400,
                height: 1.70,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField<T extends BaseDTO>(
    BuildContext context, {
    required String label,
    required T? selectedValue,
    required List<T> items,
    required Function(T?) onChanged,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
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
        // Dropdown Container
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: errorText != null
                ? Border.all(color: context.error, width: 1)
                : null,
          ),
          child: SimpleDropDownField<T>(
            selectedValue: selectedValue,
            items: items,
            onChanged: onChanged,
            labelText: '',
            errorText: errorText,
            backgroundColor: const Color(0xFFF8F8F8),
            borderRadius: 8,
          ),
        ),
        if (errorText != null) SizedBox(height: context.h(4)),
      ],
    );
  }
}
