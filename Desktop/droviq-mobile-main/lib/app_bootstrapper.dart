import 'package:flutter/material.dart';
import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/models/app_updates/app_updates_response.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:drov/data/remote/app_updates_dal.dart';
import 'package:drov/utils/helper/helper_methods.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'utils/lang/translation_service.dart';



class AppBootstrapperController extends GetxController {
  late AppUpdateResponse appUpdateResponse;
  Rx<LocaleModel> currentLocale = Rx(LocaleModel(version: 0,dictionary: {},locale: Locale('en','US')));



  @override
  void onInit() async {
    super.onInit();
    await checkVersion();
  }

  Future<void> checkVersion()async{
    try{
      final response = await AppUpdatesDal().appUpdates();
      if(!response.success) return;
      appUpdateResponse = response.data!;
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final applicationVersion = packageInfo.version;
      final serverVersion = appUpdateResponse.appUpdates.version;
      if (applicationVersion != serverVersion) {  /// There is a difference that needs to be explored
        final String newerVersion = getNewerVersion(applicationVersion, serverVersion); /// some time the app version is newer than server. e.g when stores are reviewing the app
        if(
        (serverVersion == newerVersion) /// server is newer than app so we have to update the app
            && ((Platform.isAndroid && appUpdateResponse.appUpdates.isAndroid) ||  (Platform.isIOS && appUpdateResponse.appUpdates.isIOS))  /// this platform support this update
        ){
          appUpdateDialog(
            isForce: appUpdateResponse.appUpdates.isForced,
          );
        }
      }
      await initializeAppLocale();
    }catch(e){
      //debugPrint(e.toString());
    }
  }

  Future<void> initializeAppLocale()async{
    try{
      if(await SharedPreferenceService.containsKey(PreferenceKeys.LOCALIZATION)){
        currentLocale.value = LocaleModel.fromJson(SharedPreferenceService.getObject(PreferenceKeys.LOCALIZATION)!);
        for(var lang in appUpdateResponse.languages){
          if (currentLocale.value.locale.toLanguageTag() == lang.code && (currentLocale.value.version < lang.version)) {
            final response = await AppUpdatesDal().getDictionary(lang.code);
            if(response.success){
              currentLocale.value = currentLocale.value.copyWith(dictionary: response.data, version: lang.version);
              SharedPreferenceService.setObject(PreferenceKeys.LOCALIZATION, currentLocale.value.toJson());
            }
          }
        }
      }else{
        final String platformLocale = Platform.localeName.replaceAll('_', '-');
        for(var lang in appUpdateResponse.languages){
          if(platformLocale == lang.code){
            final loc = Locale(lang.code.split('-')[0], lang.code.split('-')[1]);
            currentLocale.value = currentLocale.value.copyWith(locale: loc, version: lang.version);
            break;
          }
        }
        final response = await AppUpdatesDal().getDictionary('${currentLocale.value.locale.languageCode}-${currentLocale.value.locale.countryCode}');
        if(response.success){
          currentLocale.value = currentLocale.value.copyWith(dictionary: response.data);
          SharedPreferenceService.setObject(PreferenceKeys.LOCALIZATION, currentLocale.value.toJson());
        }
      }
      TranslationService.updateTranslations(currentLocale.value.locale.toLanguageTag().replaceAll('-', '_'), currentLocale.value.dictionary.cast<String,String>());
      Get.updateLocale(currentLocale.value.locale);
    }catch(e){
      //debugPrint('ERROR IN initializeAppLocale => $e');
    }
  }

}