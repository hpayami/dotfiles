import 'dart:typed_data';

import 'package:drov/models/user_models.dart';
import 'package:get/get.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';


class UserDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<GetUserProfileResponseDTO>> getUserProfile() async {
    return _apiService.get<GetUserProfileResponseDTO>(
      endpoint: '/Users/getuserprofile',
      fromJson: (data) => GetUserProfileResponseDTO.fromJson(data),
    );
  }
  Future<APIBaseResponse> updateProfile(UpdateProfileRequestDto body) async {
    return _apiService.put(
      endpoint: '/Users/update',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse<UploadFileResponseDto>> uploadFile(String fileName, Uint8List bytes) async {
    return _apiService.uploadFile<UploadFileResponseDto>(
      endpoint: '/Files',
      fieldName: 'ImageFile',
      fileName: fileName,
      fileBytes: bytes,
      additionalFields: {
        'UserProfile': fileName,
      },
      method: 'POST',
      fromJson: (data) => UploadFileResponseDto.fromJson(data),
    );
  }
  Future<APIBaseResponse<StatisticsResponseDTO>> getAllStatistics({required String startDate, required String endDate}) async {
    return _apiService.post<StatisticsResponseDTO>(
      endpoint: '/Users',
      body: {
        'startDate': startDate,
        'endDate': endDate
      },
      fromJson: (data) => StatisticsResponseDTO.fromJson(data),
    );
  }
  Future<APIBaseResponse<GetUserProfileResponseDTO>> deleteAccount() async {
    return _apiService.get<GetUserProfileResponseDTO>(
      endpoint: '/Users/deleteaccount',
      fromJson: (data) => data,
    );
  }
}