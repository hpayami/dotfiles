import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/socialMedia_models.dart';
import 'package:drov/models/user_models.dart';
import 'package:drov/pages/gallery/gallery_ctrl.dart';
import 'package:drov/pages/general_info/general_info_ctrl.dart';
import 'package:drov/pages/personnel/personnel_ctrl.dart';
import 'package:drov/pages/products/products_ctrl.dart';
import 'package:drov/pages/services/services_ctrl.dart';
import 'package:drov/pages/survey_questions/survey_questions_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../social_media/social_media_ctrl.dart';



class HomeCtrl extends GetxController {
  final isLoading = false.obs;
  final isButtonLoading = false.obs;
  final isDeleteButtonLoading = false.obs;
  final UserDal _userDal = UserDal();
  final Rxn<GetUserProfileResponseDTO> userProfile = Rxn<GetUserProfileResponseDTO>();
  final RxList<GetSocialMediasResponseDTO> allSocialMedias = <GetSocialMediasResponseDTO>[].obs;
  final ExpansibleController expansionTileController = ExpansibleController();
  final Rxn<SocialMediaType> socialMediaType = Rxn<SocialMediaType>();
  final TextEditingController socialUsernameCtrl = TextEditingController();
  List<String> pageTitles = <String>[
    'tabBarSocialMedia',       // SOSYAL MEDYA
    'tabBarGallery',           // GALERİ
    'tabBarGeneralInformation',// GENEL BİLGİLER
    'tabBarPersonnel',         // PERSONELLER
    'tabBarProducts',          // ÜRÜNLER
    'tabBarSurveyQuestions',   // ANKET
    'tabBarCampaigns',         // KAMPANYALAR
  ];

  @override
  void onInit() {
    init();
    bindTabsCtrl();
    super.onInit();
  }


  Future<void> init()async{
   try{
     isLoading.value = true;
     await getUserProfile();
   }catch(e){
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

  Future<void> refreshData() async {
    try {
      await getUserProfile();
      // Refresh data from all tab controllers if needed
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: 'unknownErrorMessage'.tr,
      );
    }
  }
  void bindTabsCtrl(){
    Get.put(GalleryCtrl());
    Get.put(ServicesCtrl());
    Get.put(GeneralInfoCtrl());
    Get.put(ProductsCtrl());
    Get.put(HoursCtrl());
    // Get.put(AddressesCtrl());
    Get.put(PersonnelCtrl());
    Get.put(SurveyQuestionsCtrl());
  }

  Future<void> getUserProfile() async {
    final response = await _userDal.getUserProfile();
    if (response.success) {
      userProfile.value = response.data;
      if(userProfile.value?.isActive==false){
        await SharedPreferenceService.clear();
        SharedPreferenceService.setBool(PreferenceKeys.ONBOARDING_PASSED, true);
        Get.offAllNamed('/login');
      }
    } else {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: response.message,
      );
    }
  }

  Future<void> logOut() async {
    SharedPreferenceService.clear();
    SharedPreferenceService.setBool(PreferenceKeys.ONBOARDING_PASSED, true);

    Get.delete<HomeCtrl>(force: true);
    Get.delete<SocialMediaCtrl>(force: true);

    Get.offAllNamed(Routes.login);
  }
  Future<void> shareQR(BuildContext context) async {
    try {
      final url = '${filePrefix}tr/profile/${userProfile.value!.userDirectoryName!}';

      final painter = QrPainter(
        data: url,
        version: QrVersions.auto,
        gapless: true,
        color: Colors.black,
        emptyColor: Colors.white,
      );

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      const size = Size(300, 300);

      painter.paint(canvas, size);
      final picture = recorder.endRecording();
      final image = await picture.toImage(size.width.toInt(), size.height.toInt());
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = await File('${tempDir.path}/qrcode.png').create();
      await file.writeAsBytes(pngBytes);

      final xFile = XFile(file.path);

      final box = context.findRenderObject() as RenderBox?;
      final origin = box != null
          ? box.localToGlobal(Offset.zero) & box.size
          : const Rect.fromLTWH(0, 0, 1, 1); // non-zero fallback

      await SharePlus.instance.share(
        ShareParams(
          downloadFallbackEnabled: true,
          title: 'drovQRCodeTitle'.tr,
          text: url,
          files: [xFile],
          sharePositionOrigin: origin,
        ),
      );
    } catch (e) {
      debugPrint('Error sharing QR code: $e');
    }
  }

  // Future<void> saveQR() async {
  //   try {
  //     final painter = QrPainter(
  //       data: '${filePrefix}tr/profile/${userProfile.value!.userDirectoryName!}',
  //       version: QrVersions.auto,
  //       gapless: true,
  //       color: Colors.black,
  //       emptyColor: Colors.white,
  //     );
  //
  //     // Create image from painter
  //     final recorder = ui.PictureRecorder();
  //     final canvas = Canvas(recorder);
  //     final size = const Size(300, 300);
  //
  //     painter.paint(canvas, size);
  //     final picture = recorder.endRecording();
  //     final image = await picture.toImage(size.width.toInt(), size.height.toInt());
  //     final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  //     final pngBytes = byteData!.buffer.asUint8List();
  //
  //     // Save to temporary file
  //     final tempDir = await getTemporaryDirectory();
  //     final file = await File('${tempDir.path}/qrcode.png').create();
  //     await file.writeAsBytes(pngBytes);
  //
  //     // Convert to XFile
  //     final xFile = XFile(file.path);
  //
  //     // Save to user's device instead of sharing
  //     String savedPath = await FileStorage.saveXFile(
  //         xFile,
  //         'drov_qrcode_${DateTime.now().millisecondsSinceEpoch}.png'
  //     );
  //     debugPrint('QR PNG SAVED IN THIS DIR ==> $savedPath');
  //     showStickySnackBar(
  //       context: Get.overlayContext ?? Get.context!,
  //       type: SnackType.success,
  //       title: 'Success'.tr,
  //       subTitle: 'saveQRSuccessfullyInGallery'.tr,
  //     );
  //   } catch (e) {
  //     debugPrint('Error saving QR code: $e');
  //     showStickySnackBar(
  //       context: Get.overlayContext ?? Get.context!,
  //       type: SnackType.error,
  //       title: 'Failure'.tr,
  //       subTitle: 'failedToSaveQRCode'.tr,
  //     );
  //   }
  // }

  Future<void> deleteAccount() async {
    final response = await _userDal.deleteAccount();
    if (response.success) {
      await logOut();
    } else {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: response.message,
      );
    }
  }
}

class FileStorage {
  static Future<String> getExternalDocumentPath() async {
    // To check whether permission is given for this app or not.
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      // If not we will ask for permission first
      await Permission.storage.request();
    }

    // For Android 11+ we might need additional permissions
    if (Platform.isAndroid) {
      var manageExternalStorageStatus = await Permission.manageExternalStorage.status;
      if (!manageExternalStorageStatus.isGranted) {
        await Permission.manageExternalStorage.request();
      }
    }

    Directory directory = Directory("");
    if (Platform.isAndroid) {
      // Redirects it to Pictures folder in android (better for images)
      directory = Directory("/storage/emulated/0/Pictures");
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    final exPath = directory.path;
    print("Saved Path: $exPath");
    await Directory(exPath).create(recursive: true);
    return exPath;
  }

  static Future<String> get _localPath async {
    // To get the external path from device of Pictures folder
    final String directory = await getExternalDocumentPath();
    return directory;
  }

  // Save XFile to device storage
  static Future<String> saveXFile(XFile xFile, String fileName) async {
    final path = await _localPath;
    // Create a file for the path of device and file name with extension
    File file = File('$path/$fileName');
    print("Save file to: ${file.path}");

    // Copy the XFile content to the destination
    File savedFile = await File(xFile.path).copy(file.path);
    return savedFile.path;
  }

  // Alternative method to save with timestamp to avoid conflicts
  static Future<String> saveXFileWithTimestamp(XFile xFile, String baseName, String extension) async {
    final path = await _localPath;

    // Generate timestamp for unique filename
    String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    String fileName = '${baseName}_$timestamp.$extension';

    File file = File('$path/$fileName');
    print("Save file to: ${file.path}");

    // Copy the XFile content to the destination
    File savedFile = await File(xFile.path).copy(file.path);
    return savedFile.path;
  }
}