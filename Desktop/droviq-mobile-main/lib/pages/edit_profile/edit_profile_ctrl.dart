import 'dart:io';

import 'package:drov/data/remote/addresses_dal.dart';
import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/address_models.dart';
import 'package:drov/models/user_models.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileCtrl extends GetxController {
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final UserDal _userDal = UserDal();
  final AddressesDal _addressesDal = AddressesDal();
  HomeCtrl get homeCtrl => Get.find<HomeCtrl>();
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController surnameCtrl = TextEditingController();
  final TextEditingController phoneNumberCtrl = TextEditingController();
  final TextEditingController citizenNumberCtrl = TextEditingController();
  final TextEditingController salonNameCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController wifiPassCtrl = TextEditingController();
  final TextEditingController mondayCtrl = TextEditingController();
  final TextEditingController tuesdayCtrl = TextEditingController();
  final TextEditingController wednesdayCtrl = TextEditingController();
  final TextEditingController thursdayCtrl = TextEditingController();
  final TextEditingController fridayCtrl = TextEditingController();
  final TextEditingController saturdayCtrl = TextEditingController();
  final TextEditingController sundayCtrl = TextEditingController();
  final Rxn<int> profileImageId = Rxn<int>();
  final Rxn<int> countryId = Rxn<int>();
  final Rxn<int> stateId = Rxn<int>();
  final Rxn<int> townId = Rxn<int>();
  RxString selectedImagePath = ''.obs;
  final Rxn<CountryDto> selectedCountry = Rxn<CountryDto>();
  final Rxn<StateDto> selectedState = Rxn<StateDto>();
  final Rxn<TownDto> selectedTown = Rxn<TownDto>();
  final RxList<CountryDto> countries = <CountryDto>[].obs;
  final RxList<StateDto> states = <StateDto>[].obs;
  final RxList<TownDto> towns = <TownDto>[].obs;
  final RxnString nameError = RxnString();
  final RxnString surnameError = RxnString();
  final RxnString phoneNumberError = RxnString();
  final RxnString countryError = RxnString();
  final RxnString stateError = RxnString();
  final RxnString townError = RxnString();
  late String justEdit;

  @override
  void onInit() {
    final arguments = Get.arguments as Map<String, String>?;
    justEdit = arguments?['justEdit'] ?? 'generalInfo';
    init();
    super.onInit();
  }

  Future<void> init() async {
    try {
      isLoading.value = true;
      initialFields();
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

  Future<void> initialFields() async {
    await getCountries();
    try {
      countryId.value = homeCtrl.userProfile.value?.countryId;
      stateId.value = homeCtrl.userProfile.value?.stateId;
      townId.value = homeCtrl.userProfile.value?.townId;
      selectedCountry.value = countries.firstWhereOrNull(
        (country) => country.id == countryId.value,
      );
      if (countryId.value != null) await getStates(countryId.value!);
      selectedState.value = states.firstWhereOrNull(
        (state) => state.id == stateId.value,
      );
      if (stateId.value != null) await getTowns(stateId.value!);
      selectedTown.value = towns.firstWhereOrNull(
        (city) => city.id == townId.value,
      );

      profileImageId.value = homeCtrl.userProfile.value?.profileImageId;
      nameCtrl.text = homeCtrl.userProfile.value?.name ?? '';
      surnameCtrl.text = homeCtrl.userProfile.value?.surname ?? '';
      citizenNumberCtrl.text =
          homeCtrl.userProfile.value?.citizenNumber?.toString() ?? '';
      phoneNumberCtrl.text = homeCtrl.userProfile.value?.phoneNumber ?? '';
      salonNameCtrl.text = homeCtrl.userProfile.value?.salonName ?? '';
      addressCtrl.text = homeCtrl.userProfile.value?.adress ?? '';
      wifiPassCtrl.text = homeCtrl.userProfile.value?.wifiPass ?? '';
      mondayCtrl.text = homeCtrl.userProfile.value?.monday ?? '';
      tuesdayCtrl.text = homeCtrl.userProfile.value?.tuesday ?? '';
      wednesdayCtrl.text = homeCtrl.userProfile.value?.wednesday ?? '';
      thursdayCtrl.text = homeCtrl.userProfile.value?.thursday ?? '';
      fridayCtrl.text = homeCtrl.userProfile.value?.friday ?? '';
      saturdayCtrl.text = homeCtrl.userProfile.value?.saturday ?? '';
      sundayCtrl.text = homeCtrl.userProfile.value?.sunday ?? '';
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    }
  }

  Future<void> selectImage(ImageSource imageSource) async {
    File? croppedImage;
    try {
      final ImagePicker imagePicker = ImagePicker();
      XFile? image = await imagePicker.pickImage(source: imageSource);
      if (image != null) {
        isButtonLoading.value = true;
        croppedImage = await _cropImage(imageFile: File(image.path));
        if (croppedImage == null) return;
        var fileName = image.name;
        var bytes = await croppedImage.readAsBytes();
        final response = await _userDal.uploadFile(fileName, bytes);
        if (response.success) {
          selectedImagePath.value = croppedImage.path;
          profileImageId.value = response.data?.id ?? profileImageId.value;
        } else {
          showStickySnackBar(
            context: Get.overlayContext ?? Get.context!,
            type: SnackType.error,
            title: 'Failure'.tr,
            subTitle: response.message,
          );
        }
      }
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    } finally {
      isButtonLoading.value = false;
    }
  }

  Future<File?> _cropImage({required File imageFile}) async {
    try {
      CroppedFile? croppedImg = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        compressQuality: 100,
        aspectRatio: CropAspectRatio(ratioX: 4, ratioY: 5),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'cropPageTitle'.tr,
            hideBottomControls: true,
          ),
          IOSUiSettings(
            title: 'cropPageTitle'.tr,
            aspectRatioPickerButtonHidden: true,
          ),
        ],
      );
      if (croppedImg == null) {
        return null;
      } else {
        return File(croppedImg.path);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<void> getCountries() async {
    try {
      final response = await _addressesDal.getCountries();
      if (response.success) {
        countries.value = response.data ?? [];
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
    }
  }

  Future<void> getStates(int countryId) async {
    try {
      final response = await _addressesDal.getStates(countryId);
      if (response.success) {
        states.value = response.data ?? [];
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
    }
  }

  Future<void> getTowns(int stateId) async {
    try {
      final response = await _addressesDal.getTowns(stateId);
      if (response.success) {
        towns.value = response.data ?? [];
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

  Future<void> editProfile() async {
    if (isButtonLoading.value || !validationPassed()) return;
    try {
      isButtonLoading.value = true;
      final request = UpdateProfileRequestDto(
        name: nameCtrl.text,
        surname: surnameCtrl.text,
        phoneNumber: phoneNumberCtrl.text,
        salonName: salonNameCtrl.text,
        citizenNumber: int.parse(citizenNumberCtrl.text),
        address: addressCtrl.text,
        wifiPass: wifiPassCtrl.text,
        monday: mondayCtrl.text,
        tuesday: tuesdayCtrl.text,
        wednesday: wednesdayCtrl.text,
        thursday: thursdayCtrl.text,
        friday: fridayCtrl.text,
        saturday: saturdayCtrl.text,
        sunday: sundayCtrl.text,
        profileId: profileImageId.value,
        countryId: selectedCountry.value!.id,
        stateId: selectedState.value!.id,
        townId: selectedTown.value!.id,
      );
      final response = await _userDal.updateProfile(request);
      if (response.success) {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.success,
          title: 'SnackNotificationHeaderSuccess'.tr,
          subTitle: 'successfulEditProfileMessage'.tr,
        );
        await homeCtrl.getUserProfile();
        Get.back();
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    } finally {
      isButtonLoading.value = false;
    }
  }

  bool validationPassed() {
    nameError.value = null;
    surnameError.value = null;
    phoneNumberError.value = null;
    countryError.value = null;
    stateError.value = null;
    townError.value = null;
    bool isValid = true;
    if (nameCtrl.text.isEmpty) {
      nameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (surnameCtrl.text.isEmpty) {
      surnameError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (phoneNumberCtrl.text.isEmpty) {
      phoneNumberError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (selectedCountry.value == null) {
      countryError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (selectedState.value == null) {
      stateError.value = 'fillFieldError'.tr;
      isValid = false;
    }
    if (selectedTown.value == null) {
      townError.value = 'fillFieldError'.tr;
      isValid = false;
    }

    return isValid;
  }
}
