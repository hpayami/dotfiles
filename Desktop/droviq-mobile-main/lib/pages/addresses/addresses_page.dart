import 'package:drov/models/address_models.dart';
import 'package:drov/pages/widgets/widgets.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'addresses_ctrl.dart';
import 'package:get/get.dart';

class AddressesPage extends GetView<AddressesCtrl> {
  const AddressesPage({super.key});

  Future<dynamic> _showAddAddressModal(BuildContext context) {
    controller.clearFields();
    controller.getCountries();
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
                  'addressesPageAddModalTitle'.tr,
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
                  label: 'addressesPageAddModalAddressLineHeader'.tr,
                  controller: controller.addressLineCtrl,
                  errorText: controller.addAddressLinError.value,
                  maxLines: 3,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addressesPageAddModalPhoneHeader'.tr,
                  controller: controller.phoneCtrl,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<CountryDto>(
                  context,
                  label: 'addressesPageAddModalCountryHeader'.tr,
                  selectedValue: controller.selectedCountry.value,
                  items: controller.countries,
                  onChanged: (value) {
                    if (value != null) controller.setCountryField(value);
                  },
                  errorText: controller.countryError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<StateDto>(
                  context,
                  label: 'addressesPageAddModalStateHeader'.tr,
                  selectedValue: controller.selectedState.value,
                  items: controller.states,
                  onChanged: (value) {
                    if (value != null) controller.setStateField(value);
                  },
                  errorText: controller.stateError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<TownDto>(
                  context,
                  label: 'addressesPageAddModalTownHeader'.tr,
                  selectedValue: controller.selectedTown.value,
                  items: controller.towns,
                  onChanged: (value) {
                    if (value != null) controller.setTownField(value);
                  },
                  errorText: controller.townError.value,
                ),
                SizedBox(height: context.h(24)),
                // Map Section
                Text(
                  'Location',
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
                  height: context.h(250),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Obx(() {
                      List<Marker> markers = [];
                      if (controller.selectedLatitude.value != null &&
                          controller.selectedLongitude.value != null) {
                        markers.add(
                          Marker(
                            width: 80.0,
                            height: 80.0,
                            point: LatLng(
                              controller.selectedLatitude.value!,
                              controller.selectedLongitude.value!,
                            ),
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 40.0,
                            ),
                          ),
                        );
                      }

                      return Stack(
                        children: [
                          FlutterMap(
                            mapController: controller.mapController,
                            options: MapOptions(
                              initialCenter: const LatLng(39.9334, 32.8597),
                              initialZoom: 8,
                              onTap: (tapPosition, latLng) {
                                controller.updateSelectedLocation(
                                  latLng.latitude,
                                  latLng.longitude,
                                );
                              },
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.qrsoft.drov',
                              ),
                              MarkerLayer(markers: markers),
                            ],
                          ),
                          Positioned(
                            bottom: context.w(8),
                            right: context.w(8),
                            child: FloatingActionButton(
                              onPressed: controller.goToCurrentLocation,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.padded,
                              backgroundColor: context.yellow,
                              child: const Icon(
                                Icons.my_location,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addressesPageAddModalButtonText'.tr,
                  onPressed: () => controller.addAddress(),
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

  Future<dynamic> _showEditAddressModal(
    BuildContext context,
    AddressDto address,
  ) {
    controller.clearFields();
    controller.populateEditFields(address);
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
                  'addressesPageEditModalTitle'.tr,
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
                  label: 'addressesPageAddModalAddressLineHeader'.tr,
                  controller: controller.addressLineCtrl,
                  errorText: controller.addAddressLinError.value,
                  maxLines: 3,
                ),
                SizedBox(height: context.h(24)),
                _buildModalInputField(
                  context,
                  label: 'addressesPageAddModalPhoneHeader'.tr,
                  controller: controller.phoneCtrl,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<CountryDto>(
                  context,
                  label: 'addressesPageAddModalCountryHeader'.tr,
                  selectedValue: controller.selectedCountry.value,
                  items: controller.countries,
                  onChanged: (value) {
                    if (value != null) controller.setCountryField(value);
                  },
                  errorText: controller.countryError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<StateDto>(
                  context,
                  label: 'addressesPageAddModalStateHeader'.tr,
                  selectedValue: controller.selectedState.value,
                  items: controller.states,
                  onChanged: (value) {
                    if (value != null) controller.setStateField(value);
                  },
                  errorText: controller.stateError.value,
                ),
                SizedBox(height: context.h(24)),
                _buildModalDropdownField<TownDto>(
                  context,
                  label: 'addressesPageAddModalTownHeader'.tr,
                  selectedValue: controller.selectedTown.value,
                  items: controller.towns,
                  onChanged: (value) {
                    if (value != null) controller.setTownField(value);
                  },
                  errorText: controller.townError.value,
                ),
                SizedBox(height: context.h(24)),
                // Map Section
                Text(
                  'Location',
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
                  height: context.h(250),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Obx(() {
                      List<Marker> markers = [];
                      if (controller.selectedLatitude.value != null &&
                          controller.selectedLongitude.value != null) {
                        markers.add(
                          Marker(
                            width: 80.0,
                            height: 80.0,
                            point: LatLng(
                              controller.selectedLatitude.value!,
                              controller.selectedLongitude.value!,
                            ),
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 40.0,
                            ),
                          ),
                        );
                      }

                      return Stack(
                        children: [
                          FlutterMap(
                            mapController: controller.mapController,
                            options: MapOptions(
                              initialCenter: LatLng(
                                controller.selectedLatitude.value ?? 39.9334,
                                controller.selectedLongitude.value ?? 32.8597,
                              ),
                              initialZoom: 15,
                              onTap: (tapPosition, latLng) {
                                controller.updateSelectedLocation(
                                  latLng.latitude,
                                  latLng.longitude,
                                );
                              },
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.qrsoft.drov',
                              ),
                              MarkerLayer(markers: markers),
                            ],
                          ),
                          Positioned(
                            bottom: context.w(8),
                            right: context.w(8),
                            child: FloatingActionButton(
                              onPressed: controller.goToCurrentLocation,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.padded,
                              backgroundColor: context.yellow,
                              child: const Icon(
                                Icons.my_location,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                SizedBox(height: context.h(32)),
                _buildModalButton(
                  context,
                  text: 'addressesPageEditModalButtonText'.tr,
                  onPressed: () => controller.editAddress(address),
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
    TextInputType? keyboardType,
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
            keyboardType: keyboardType,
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

  Widget _buildModalDropdownField<T extends BaseDTO>(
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
                      'Addresses'.tr,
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

              if (controller.allAddresses.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LottieHelper.emptyAnimation(size: 200),
                      SizedBox(height: context.h(24)),
                      Text(
                        'addressesPageEmptyMessage'.tr,
                        style: TextStyle(
                          fontFamily: context.roboto,
                          color: context.textSecondary,
                          fontWeight: FontWeight.w500,
                          fontSize: context.fs(17),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.all(context.w(24)),
                itemCount: controller.allAddresses.length,
                itemBuilder: (context, index) {
                  final address = controller.allAddresses[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: context.h(12)),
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
                            return AddressDetailsModal(
                              address: address,
                              deleteButtonLoading:
                                  controller.isDeleteButtonLoading,
                              onEditTap: () {
                                Get.back();
                                _showEditAddressModal(context, address);
                              },
                              onDeleteTap: () {
                                controller.deleteAddress(address.id);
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
                                Icons.location_on,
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
                                    address.addressLine ?? '',
                                    style: TextStyle(
                                      fontFamily: context.poppins,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.fs(16),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (address.phoneNumber != null &&
                                      address.phoneNumber!.isNotEmpty) ...[
                                    SizedBox(height: context.h(4)),
                                    Text(
                                      address.phoneNumber ?? '',
                                      style: TextStyle(
                                        fontFamily: context.roboto,
                                        color: context.textSecondary,
                                        fontWeight: FontWeight.w400,
                                        fontSize: context.fs(14),
                                      ),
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
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAddressModal(context),
        backgroundColor: context.yellow,
        foregroundColor: Colors.white,
        child: Icon(Icons.add, size: context.w(25)),
      ),
    );
  }
}
