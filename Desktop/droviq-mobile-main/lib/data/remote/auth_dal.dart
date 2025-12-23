import 'package:drov/models/authentication/authentication_request_dto.dart';
import 'package:drov/models/authentication/authentication_response_dto.dart';
import 'package:drov/models/base_response.dart';
import 'package:get/get.dart';
import 'base_dal.dart';

class AuthDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<LoginResponseDTO>> login(
      LoginRequestDTO requestQuery) async {
    return _apiService.post<LoginResponseDTO>(
      endpoint: '/Auth/login',
      body: requestQuery.toJson(),
      fromJson: (data) => LoginResponseDTO.fromJson(data),
    );
  }

  Future<APIBaseResponse> signUp(SignUpRequestDTO requestQuery) async {
    return _apiService.post(
      endpoint: '/Auth/register',
      body: requestQuery.toJson(),
      fromJson: (data) => {},
    );
  }

  Future<APIBaseResponse> sendVerificationCode({required String email}) async {
    return _apiService.post(
      endpoint: '/Auth/sendverificationcode',
      body: {
        'email': email,
      },
      fromJson: (data) => {},
    );
  }

  Future<APIBaseResponse> verifyCode(VerifyCodeRequestDTO requestQuery) async {
    return _apiService.post(
      endpoint: '/Auth/verifycode',
      body: requestQuery.toJson(),
      fromJson: (data) => {},
    );
  }

  Future<APIBaseResponse> forgotPassword(
      ForgotPasswordRequestDTO requestQuery) async {
    return _apiService.put(
      endpoint: '/Auth/forgot-password',
      body: requestQuery.toJson(),
      fromJson: (data) => {},
    );
  }

  Future<APIBaseResponse> resetPassword(
      ResetPasswordRequestDTO requestQuery) async {
    return _apiService.put(
      endpoint: '/Auth/reset-password',
      body: requestQuery.toJson(),
      fromJson: (data) => {},
    );
  }
}
