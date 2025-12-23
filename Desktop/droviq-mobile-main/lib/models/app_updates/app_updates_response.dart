import 'package:flutter/material.dart';

class AppUpdateResponse{
  final List<LanguageModel> languages;
  final AppVersionModel appUpdates;
  AppUpdateResponse({required this.languages,required this.appUpdates});

  factory AppUpdateResponse.fromJson(Map<String, dynamic> json) {
    List<LanguageModel> languagesVersion = [];
    AppVersionModel appVersion;

    for(var lang in json['languageVersions']){
      languagesVersion.add(LanguageModel(version: lang['version'], code: lang['code']));
    }
    appVersion = AppVersionModel(
      version: json['appUpdate']['version'],
      fixes: json['appUpdate']['fixes'],
      isForced: json['appUpdate']['isForced'],
      isAndroid: json['appUpdate']['isAndroid'],
      isIOS: json['appUpdate']['isIOS'],
    );

    return AppUpdateResponse(
      languages: languagesVersion,
      appUpdates: appVersion,
    );
  }
}

class LocaleModel{
  final Map<String, dynamic> dictionary;
  final Locale locale;
  final int version;
  LocaleModel({required this.dictionary,required this.locale, required this.version});

  factory LocaleModel.fromJson(Map<String, dynamic> json) {
    return LocaleModel(
      dictionary: json['dictionary'],
      locale:  Locale(json['locale'].split('-')[0], json['locale'].split('-')[1]),
      version: json['version'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dictionary':dictionary,
      'locale':locale.toLanguageTag(),
      'version':version,
    };
  }

  LocaleModel copyWith({
    Map<String, dynamic>? dictionary,
    Locale? locale,
    int? version,
  }) {
    return LocaleModel(
      dictionary: dictionary ?? this.dictionary,
      locale: locale ?? this.locale,
      version: version ?? this.version,
    );
  }

}

class LanguageModel{
  final String code;
  final int version;
  LanguageModel({required this.version, required this.code});

  @override
  bool operator ==(Object other) {
    return other is LanguageModel &&
        other.runtimeType == runtimeType &&
        other.code == code &&
        other.version == version;
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, version);
}
class AppVersionModel{
  final String fixes;
  final String version;
  final bool isForced;
  final bool isAndroid;
  final bool isIOS;

  AppVersionModel({
    required this.version,
    required this.fixes,
    required this.isForced,
    required this.isAndroid,
    required this.isIOS,
  });
}
