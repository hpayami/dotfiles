class APIBaseResponse<T> {
  final int statusCode;
  final bool success;
  final String message;
  final T? data;

  APIBaseResponse({
    required this.statusCode,
    required this.success,
    required this.message,
    this.data,
  });

  factory APIBaseResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT, int statusCode) {
    return APIBaseResponse(
      statusCode: statusCode,
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }

  factory APIBaseResponse.error(String message, int statusCode) {
    return APIBaseResponse(success: false, message: message, statusCode: statusCode);
  }
}