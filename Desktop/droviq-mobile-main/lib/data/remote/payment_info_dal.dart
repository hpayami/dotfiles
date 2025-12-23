import 'package:drov/models/payment_info_models.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';
import 'package:get/get.dart';


class PaymentInfoDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<PaymentInformationDto>>> getAllPaymentInfos() async {
    return _apiService.get<List<PaymentInformationDto>>(
      endpoint: '/PaymentInformations/getall',
      fromJson: (data) => (data as List).map((item) => PaymentInformationDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse> addSPaymentInfo(AddPaymentDto body) async {
    return _apiService.post(
      endpoint: '/PaymentInformations',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updatePaymentInfo(UpdatePaymentDto body) async {
    return _apiService.put(
      endpoint: '/PaymentInformations',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deletePaymentInfo({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/PaymentInformations',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
}