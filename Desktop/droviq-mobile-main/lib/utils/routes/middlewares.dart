import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/local/preference_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_pages.dart';


class HomeMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (!SharedPreferenceService.getBool(PreferenceKeys.ONBOARDING_PASSED, defaultValue: false)!) {
      print('GOING TO onboarding1 PAGE');
      return RouteSettings(name: Routes.onboarding1);
    }
    else if (SharedPreferenceService.getString(PreferenceKeys.TOKEN) == null && route != Routes.login) {
      print('GOING TO LOGIN PAGE');
      return RouteSettings(name: Routes.login);
    }
    return null;
  }


  // @override
  // GetPage? onPageCalled(GetPage? page) {
  //   if (Get.isRegistered<HomeCtrl>()) {
  //     Get.find<HomeCtrl>().updateDashboard();
  //   }
  //   return page;
  // }
}