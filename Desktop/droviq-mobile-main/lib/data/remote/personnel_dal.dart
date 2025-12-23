import 'package:drov/models/personnel_models.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';
import 'package:get/get.dart';


class PersonnelDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<PersonnelDto>>> getAllPersonnel() async {
    return _apiService.get<List<PersonnelDto>>(
      endpoint: '/Personels/getall',
      fromJson: (data) => (data as List).map((item) => PersonnelDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse> addPersonnel(AddPersonnelDto body) async {
    return _apiService.post(
      endpoint: '/Personels',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updatePersonnel(EditPersonnelDto body) async {
    return _apiService.put(
      endpoint: '/Personels',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deletePersonnel({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/Personels',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> resetRates() async {
    return _apiService.get(
      endpoint: '/Personels/resetrates',
      fromJson: (data) => data,
    );
  }
}