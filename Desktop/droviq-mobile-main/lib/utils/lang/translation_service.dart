import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'en_US.dart';
import 'tr_TR.dart';

class TranslationService extends Translations {
  static Locale? get locale => Get.deviceLocale;
  static const fallbackLocale = Locale('en', 'US');

  static Map<String, Map<String, String>> dynamicTranslations = {};

  @override
  Map<String, Map<String, String>> get keys {
    final allTranslations = {
      'en_US': en_US,
      'tr_TR': tr_TR,
    };
    allTranslations.addAll(dynamicTranslations);
    return allTranslations;
  }


  static void updateTranslations(String localeKey, Map<String, String> translations) {
    // dynamicTranslations[localeKey] = translations;
    // Get.clearTranslations();
    // Get.addTranslations(dynamicTranslations);
  }
}