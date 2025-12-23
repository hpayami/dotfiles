import 'package:drov/models/address_models.dart';
import 'package:get/get.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';


class AddressesDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<CountryDto>>> getCountries() async {
    return _apiService.get<List<CountryDto>>(
      endpoint: '/Locations/getcountries',
      fromJson: (data) => (data as List).map((item) => CountryDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse<List<StateDto>>> getStates(int countryId) async {

    return _apiService.get<List<StateDto>>(
      endpoint: '/Locations/getstates?countryId=$countryId',
      fromJson: (data) => (data as List).map((item) => StateDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse<List<TownDto>>> getTowns(int stateId) async {
    return _apiService.get<List<TownDto>>(
      endpoint: '/Locations/gettowns?stateId=$stateId',
      fromJson: (data) => (data as List).map((item) => TownDto.fromJson(item)).toList(),
    );
  }

  Future<APIBaseResponse<List<AddressDto>>> getAllAddress() async {
    return _apiService.get<List<AddressDto>>(
      endpoint: '/Addresses/getall',
      fromJson: (data) => (data as List).map((item) => AddressDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse> addAddress(AddAddressDto body) async {
    return _apiService.post(
      endpoint: '/Addresses',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updateAddress(EditAddressDto body) async {
    return _apiService.put(
      endpoint: '/Addresses',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deleteAddress({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/Addresses',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
}