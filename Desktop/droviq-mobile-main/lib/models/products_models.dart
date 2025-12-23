import 'package:drov/models/user_models.dart';

class ProductDto {
  int? id;
  int? userId;
  int? productImageId;
  String? name;
  String? description;
  double? price;
  double? oldPrice;
  String? createDate;
  bool? isDeleted;
  UploadFileResponseDto? productImage;
  int? productType;

  ProductDto({
    this.id,
    this.userId,
    this.productImageId,
    this.name,
    this.description,
    this.price,
    this.oldPrice,
    this.createDate,
    this.isDeleted,
    this.productImage,
    this.productType,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'],
      userId: json['userId'],
      productImageId: json['productImageId'],
      name: json['name'],
      description: json['description'],
      price: json['price']?.toDouble(), // Ensure it's double
      oldPrice: json['oldPrice']?.toDouble(),
      createDate: json['createDate'],
      isDeleted: json['isDeleted'],
      productImage: json['productImage'] != null
          ? UploadFileResponseDto.fromJson(json['productImage'])
          : null,
      productType: json['productType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'productImageId': productImageId,
      'name': name,
      'description': description,
      'price': price,
      'oldprice': oldPrice,
      'createDate': createDate,
      'isDeleted': isDeleted,
      'productImage': productImage?.toJson(),
      'productType': productType,
    };
  }
}
class AddProductDto {
  int? userId;
  int? productImageId;
  String? name;
  String? description;
  double? price;
  double? oldPrice;
  ProductType? productType;

  AddProductDto({
    this.userId,
    this.productImageId,
    this.name,
    this.description,
    this.price,
    this.oldPrice,
    this.productType,
  });

  factory AddProductDto.fromJson(Map<String, dynamic> json) {
    return AddProductDto(
      userId: json['userId'],
      productImageId: json['productImageId'],
      name: json['name'],
      description: json['description'],
      price: json['price']?.toDouble(),
      oldPrice: json['oldPrice']?.toDouble(),
      productType: ProductType.fromString(json['productType']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'productImageId': productImageId,
      'name': name,
      'description': description,
      'price': price,
      'oldprice': oldPrice,
      'productType': productType?.toJson(),
    };
  }
}
class EditProductDto {
  int? id;
  int? productImageId;
  String? name;
  String? description;
  double? price;
  double? oldPrice;
  ProductType? productType;

  EditProductDto({
    this.id,
    this.productImageId,
    this.name,
    this.description,
    this.price,
    this.oldPrice,
    this.productType,
  });

  factory EditProductDto.fromJson(Map<String, dynamic> json) {
    return EditProductDto(
      id: json['id'],
      productImageId: json['productImageId'],
      name: json['name'],
      description: json['description'],
      price: json['price']?.toDouble(),
      oldPrice: json['oldPrice']?.toDouble(),
      productType: ProductType.fromString(json['productType']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productImageId': productImageId,
      'name': name,
      'description': description,
      'price': price,
      'oldprice': oldPrice,
      'productType': productType?.toJson(),
    };
  }
}


enum ProductType {
  Products,
  Gallery,
  Services;

  static ProductType fromString(String value) {
    return ProductType.values.firstWhere(
          (e) => e.toString().split('.').last == value,
      orElse: () => ProductType.Products,
    );
  }

  static String fromIndex(int index) {
    if (index >= 0 && index < ProductType.values.length) {
      return ProductType.values[index].toJson();
    }
    throw ArgumentError('Index $index is out of range. Valid range is 0-${ProductType.values.length - 1}');
  }

  String toJson() {
    return toString().split('.').last;
  }
}