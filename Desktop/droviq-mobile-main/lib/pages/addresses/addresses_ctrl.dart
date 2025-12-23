import 'package:drov/data/remote/addresses_dal.dart';
import 'package:drov/models/address_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';


class AddressesCtrl extends GetxController {
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final AddressesDal _addressesDal = AddressesDal();
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final RxList<AddressDto> allAddresses = <AddressDto>[].obs;

  final phoneCtrl = TextEditingController();
  final addressLineCtrl = TextEditingController();
  final Rxn<int> countryId = Rxn<int>();
  final Rxn<int> stateId = Rxn<int>();
  final Rxn<int> townId = Rxn<int>();
  final Rxn<CountryDto> selectedCountry = Rxn<CountryDto>();
  final Rxn<StateDto> selectedState = Rxn<StateDto>();
  final Rxn<TownDto> selectedTown = Rxn<TownDto>();
  final RxList<CountryDto> countries = <CountryDto>[].obs;
  final RxList<StateDto> states = <StateDto>[].obs;
  final RxList<TownDto> towns = <TownDto>[].obs;
  final RxnString countryError = RxnString();
  final RxnString stateError = RxnString();
  final RxnString townError = RxnString();
  final RxnString addAddressLinError = RxnString();
  final Rxn<double> selectedLatitude = Rxn<double>();
  final Rxn<double> selectedLongitude = Rxn<double>();
  final Location _location = Location();
  LatLng? _currentLocation;
  final MapController mapController = MapController();



  @override
  void onInit() {
    init();
    super.onInit();
  }

  Future<void> init() async {
    try {
      isLoading.value = true;
      await getAllAddresses();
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

  Future<void> getAllAddresses() async {
    try {
      final response = await _addressesDal.getAllAddress();
      if (response.success) {
        allAddresses.value = response.data!;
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

  Future<void> getCountries()async{
    try{
      final response = await _addressesDal.getCountries();
      if (response.success) {
        countries.value = response.data?? [];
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
    }
  }
  Future<void> getStates(int countryId)async{
    try{
      final response = await _addressesDal.getStates(countryId);
      if (response.success) {
        states.value = response.data?? [];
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
    }
  }
  Future<void> getTowns(int stateId)async{
    try{
      final response = await _addressesDal.getTowns(stateId);
      if (response.success) {
        towns.value = response.data?? [];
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
    }
  }

  Future<void> setCountryField(CountryDto countryDTO) async {
    selectedCountry.value = countryDTO;
    selectedState.value = null;
    selectedTown.value = null;
    states.value = [];
    towns.value = [];
    await getStates(countryDTO.id!);
  }
  Future<void> setStateField(StateDto stateDTO) async {
    selectedState.value = stateDTO;
    selectedTown.value = null;
    towns.value = [];
    await getTowns(stateDTO.id!);
  }
  Future<void> setTownField(TownDto townDTO) async {
    selectedTown.value = townDTO;
  }

  void updateSelectedLocation(double latitude, double longitude) {
    selectedLatitude.value = latitude;
    selectedLongitude.value = longitude;
  }

  Future<void> addAddress()async{
    if(!addAddressValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _addressesDal.addAddress(AddAddressDto(
        userId: homeCtrl.userProfile.value!.id!,
        addressLine: addressLineCtrl.text,
        phoneNumber: phoneCtrl.text,
        countryId: selectedCountry.value!.id,
        stateId: selectedState.value!.id,
        townId: selectedTown.value!.id,
        latitude: selectedLatitude.value,
        longitude: selectedLongitude.value,
      ));
      if (response.success) {
        await getAllAddresses();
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
    addressLineCtrl.clear();
    phoneCtrl.clear();
    addAddressLinError.value = null;
    countryId.value = null;
    stateId.value = null;
    townId.value = null;
    selectedCountry.value = null;
    selectedState.value = null;
    selectedTown.value = null;
    countries.value = [];
    states.value = [];
    towns.value = [];
    countryError.value = null;
    stateError.value = null;
    townError.value = null;
    selectedLatitude.value = null;
    selectedLongitude.value = null;
  }
  bool addAddressValidationPassed(){
    addAddressLinError.value = null;
    bool isValid = true;
    if(addressLineCtrl.text.isEmpty) {
      addAddressLinError.value = 'fillFieldError'.tr;
      isValid = false;
    }

    return isValid;
  }

  Future<void> populateEditFields(AddressDto address) async{
    phoneCtrl.text = address.phoneNumber ?? '';
    addressLineCtrl.text = address.addressLine ?? '';
    selectedLatitude.value = address.latitude;
    selectedLongitude.value = address.longitude;
    if(selectedLongitude.value!=null && selectedLatitude.value!=null) {
      mapController.move(LatLng(selectedLatitude.value!, selectedLongitude.value!), 15.0);
    }
    await getCountries();
    countryId.value = address.countryId;
    stateId.value = address.stateId;
    townId.value = address.townId;
    selectedCountry.value = countries.firstWhereOrNull((country)=> country.id == countryId.value);
    if(countryId.value!=null) await getStates(countryId.value!);
    selectedState.value = states.firstWhereOrNull((state)=> state.id == stateId.value);
    if(stateId.value!=null) await getTowns(stateId.value!);
    selectedTown.value = towns.firstWhereOrNull((city)=> city.id == townId.value);
  }
  Future<void> editAddress(AddressDto address)async{
    if(!addAddressValidationPassed()) return;
    try{
      isButtonLoading.value = true;
      final response = await _addressesDal.updateAddress(EditAddressDto(
        id: address.id,
        userId: homeCtrl.userProfile.value!.id!,
        addressLine: addressLineCtrl.text,
        phoneNumber: phoneCtrl.text,
        countryId: selectedCountry.value!.id,
        stateId: selectedState.value!.id,
        townId: selectedTown.value!.id,
        latitude: selectedLatitude.value,
        longitude: selectedLongitude.value,
      ));
      if (response.success) {
        await getAllAddresses();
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
  Future<void> deleteAddress(int? addressId) async {
    if(addressId==null) return;
    try {
      isDeleteButtonLoading.value = true;
      final response = await _addressesDal.deleteAddress(id: addressId);
      if (response.success) {
        await getAllAddresses();
        Get.back();
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'Success'.tr,
          subTitle: 'Product deleted successfully.'.tr, // Add translation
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

  Future<void> goToCurrentLocation() async {
    try {
      bool serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await _location.requestService();
        if (!serviceEnabled) {
          showStickySnackBar(
            context: Get.overlayContext ?? Get.context!,
            type: SnackType.error,
            title: 'Failure'.tr,
            subTitle: "Location services are disabled.",
          );
          return;
        }
      }

      PermissionStatus permissionStatus = await _location.hasPermission();
      if (permissionStatus == PermissionStatus.denied) {
        permissionStatus = await _location.requestPermission();
        if (permissionStatus == PermissionStatus.denied) {
          showStickySnackBar(
            context: Get.overlayContext ?? Get.context!,
            type: SnackType.error,
            title: 'Failure'.tr,
            subTitle: "Location permissions are denied.",
          );
          return;
        }
      }

      if (permissionStatus == PermissionStatus.deniedForever) {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: "Location permissions are permanently denied. Please allow in settings.",
        );
        return;
      }

      LocationData locationData = await _location.getLocation();
      if (locationData.latitude != null && locationData.longitude != null) {
        _currentLocation = LatLng(locationData.latitude!, locationData.longitude!);

        mapController.move(_currentLocation!, 15.0);
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: "Could not get current location.",
        );
      }
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: "Error getting location: $e",
      );
    }
  }
}

