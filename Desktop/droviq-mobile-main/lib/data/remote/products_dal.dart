import 'package:drov/models/products_models.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';
import 'package:get/get.dart';


class ProductsDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<ProductDto>>> getAllProduct({required String productType}) async {
    return _apiService.get<List<ProductDto>>(
      endpoint: '/Products/getall',
      query: {
        'productType': productType,
      },
      fromJson: (data) => (data as List).map((item) => ProductDto.fromJson(item)).toList(),
    );
  }

  Future<APIBaseResponse> addProduct(AddProductDto body) async {
    return _apiService.post(
      endpoint: '/Products',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updateProduct(EditProductDto body) async {
    return _apiService.put(
      endpoint: '/Products',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deleteProduct({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/Products',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
}