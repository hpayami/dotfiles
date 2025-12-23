import 'package:drov/models/socialMedia_models.dart';
import 'package:get/get.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';


class SocialMediaDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<GetSocialMediasResponseDTO>>> getAllSocialMedias() async {
    return _apiService.get<List<GetSocialMediasResponseDTO>>(
      endpoint: '/SocialMedias/getall',
      fromJson: (data) => (data as List).map((item) => GetSocialMediasResponseDTO.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse> addSocialMedia(AddSocialMediaRequestDTO body) async {
    return _apiService.post(
      endpoint: '/SocialMedias',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updateSocialMedia(UpdateSocialMediaRequestDTO body) async {
    return _apiService.put(
      endpoint: '/SocialMedias',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deleteSocialMedia({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/SocialMedias',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
}