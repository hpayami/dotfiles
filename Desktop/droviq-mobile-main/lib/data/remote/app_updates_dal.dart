import 'package:get/get.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/app_updates/app_updates_response.dart';
import 'package:drov/models/base_response.dart';


class AppUpdatesDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<AppUpdateResponse>> appUpdates() async {
    return _apiService.get<AppUpdateResponse>(
      endpoint: '/AppUpdates',
      fromJson: (data) => AppUpdateResponse.fromJson(data),
    );
  }
  Future<APIBaseResponse<Map<String, dynamic>>> getDictionary(String iso) async {
    return _apiService.get<Map<String, dynamic>>(
      endpoint: '/Translates/languages/$iso',
      fromJson: (data) => data,
    );
  }
}