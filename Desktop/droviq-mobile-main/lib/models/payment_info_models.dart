class PaymentInformationDto {
  final int id;
  final int userId;
  final String? fullName;
  final String? ibanNumber;
  final String? bankName;
  final DateTime createDate;
  final bool isDeleted;

  PaymentInformationDto({
    required this.id,
    required this.userId,
    this.fullName,
    this.ibanNumber,
    this.bankName,
    required this.createDate,
    required this.isDeleted,
  });

  factory PaymentInformationDto.fromJson(Map<String, dynamic> json) {
    return PaymentInformationDto(
      id: json['id'] as int,
      userId: json['userId'] as int,
      fullName: json['fullName'] as String?,
      ibanNumber: json['ibanNumber'] as String?,
      bankName: json['bankName'] as String?,
      createDate: DateTime.parse(json['createDate'] as String),
      isDeleted: json['isDeleted'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'fullName': fullName,
      'ibanNumber': ibanNumber,
      'bankName': bankName,
      'createDate': createDate.toIso8601String(),
      'isDeleted': isDeleted,
    };
  }

  @override
  String toString() {
    return 'PaymentInformationDto{id: $id, userId: $userId, fullName: $fullName, ibanNumber: $ibanNumber, bankName: $bankName, createDate: $createDate, isDeleted: $isDeleted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentInformationDto &&
        other.id == id &&
        other.userId == userId &&
        other.fullName == fullName &&
        other.ibanNumber == ibanNumber &&
        other.bankName == bankName &&
        other.createDate == createDate &&
        other.isDeleted == isDeleted;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      userId,
      fullName,
      ibanNumber,
      bankName,
      createDate,
      isDeleted,
    );
  }
}
class AddPaymentDto {
  final int userId;
  final String fullName;
  final String ibanNumber;
  final String bankName;

  AddPaymentDto({
    required this.userId,
    required this.fullName,
    required this.ibanNumber,
    required this.bankName,
  });

  factory AddPaymentDto.fromJson(Map<String, dynamic> json) {
    return AddPaymentDto(
      userId: json['userId'] as int,
      fullName: json['fullName'] as String,
      ibanNumber: json['ibanNumber'] as String,
      bankName: json['bankName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'fullName': fullName,
      'ibanNumber': ibanNumber,
      'bankName': bankName,
    };
  }
}
class UpdatePaymentDto {
  final int id;
  final String fullName;
  final String ibanNumber;
  final String bankName;

  UpdatePaymentDto({
    required this.id,
    required this.fullName,
    required this.ibanNumber,
    required this.bankName,
  });

  factory UpdatePaymentDto.fromJson(Map<String, dynamic> json) {
    return UpdatePaymentDto(
      id: json['id'] as int,
      fullName: json['fullName'] as String,
      ibanNumber: json['ibanNumber'] as String,
      bankName: json['bankName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'ibanNumber': ibanNumber,
      'bankName': bankName,
    };
  }
}