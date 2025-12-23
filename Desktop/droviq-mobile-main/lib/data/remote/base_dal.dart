import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/local/preference_keys.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:get/get.dart';
import 'package:drov/models/base_response.dart';
import 'package:flutter/foundation.dart';

class ApiClient extends GetConnect {
  // flip to true if you ever want to see detailed API logs again
  static const bool _enableApiLogs = false;

  @override
  void onInit() {
    httpClient.baseUrl = serverHostName;
    httpClient.defaultContentType = "application/json";
    httpClient.timeout = const Duration(seconds: 20);

    /// Request modifier to add authorization token to all requests
    httpClient.addRequestModifier<dynamic>((request) async {
      final token = SharedPreferenceService.getString(PreferenceKeys.TOKEN);
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      return request;
    });

    /// Response modifiers for logging
    httpClient.addResponseModifier<dynamic>((request, response) async {
      if (_enableApiLogs) {
        final statusCode = response.statusCode ?? 0;
        final statusSymbol = statusCode >= 200 && statusCode < 300
            ? '✅'
            : statusCode >= 400 && statusCode < 500
            ? '⚠️'
            : statusCode >= 500
            ? '❌'
            : '🔄';

        debugPrint(
            '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ API RESPONSE $statusSymbol ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        debugPrint('📌 URL: ${request.url}');

        final bodyData = await request.bodyBytes.fold<List<int>>(
          <int>[],
              (previous, element) => previous..addAll(element),
        );
        if (bodyData.isNotEmpty) {
          debugPrint(
              '📋 REQUEST_Body: ${String.fromCharCodes(bodyData)}');
        }

        debugPrint(
            '🔢 Status_Code: ${response.statusCode} $statusSymbol');
        debugPrint('📦 RESPONSE_Body: ${response.bodyString}');
        debugPrint(
            '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      }

      return response;
    });

    /// Auth interceptor to handle token refresh when 401 is received
    httpClient.addAuthenticator<dynamic>((request) async {
      if (_enableApiLogs) {
        debugPrint('Received 401, attempting to refresh token...');
      }

      final refreshToken =
      SharedPreferenceService.getString(PreferenceKeys.REFRESH_TOKEN);

      if (refreshToken != null) {
        try {
          // Make a request to refresh the token
          final response = await post(
            '/Auth/refresh-token',
            {'refreshToken': refreshToken},
          );

          if (response.statusCode == 200) {
            final newToken = response.body['data']['token'];
            final newRefreshToken =
            response.body['data']['refreshToken'];

            await SharedPreferenceService.setString(
                PreferenceKeys.TOKEN, newToken);
            await SharedPreferenceService.setString(
                PreferenceKeys.REFRESH_TOKEN, newRefreshToken);

            request.headers['Authorization'] = 'Bearer $newToken';

            if (_enableApiLogs) {
              debugPrint('Token refreshed successfully');
            }
          } else {
            if (_enableApiLogs) {
              debugPrint(
                  'Token refresh failed. Logging out user.');
            }
            final onboardingPassed =
            SharedPreferenceService.getBool(
                PreferenceKeys.ONBOARDING_PASSED,
                defaultValue: false)!;
            await SharedPreferenceService.clear();
            SharedPreferenceService.setBool(
                PreferenceKeys.ONBOARDING_PASSED, onboardingPassed);
            Get.offAllNamed('/login');
          }
        } catch (e) {
          if (_enableApiLogs) {
            debugPrint('Error during token refresh: $e');
          }
          final onboardingPassed =
          SharedPreferenceService.getBool(
              PreferenceKeys.ONBOARDING_PASSED,
              defaultValue: false)!;
          await SharedPreferenceService.clear();
          SharedPreferenceService.setBool(
              PreferenceKeys.ONBOARDING_PASSED, onboardingPassed);
          Get.offAllNamed('/login');
        }
      } else {
        if (_enableApiLogs) {
          debugPrint(
              'No refresh token available. Redirecting to login.');
        }
        final onboardingPassed =
        SharedPreferenceService.getBool(
            PreferenceKeys.ONBOARDING_PASSED,
            defaultValue: false)!;
        await SharedPreferenceService.clear();
        SharedPreferenceService.setBool(
            PreferenceKeys.ONBOARDING_PASSED, onboardingPassed);
        Get.offAllNamed('/login');
      }

      return request;
    });

    // Set retry count for authentication
    httpClient.maxAuthRetries = 1;

    super.onInit();
  }
}


class ApiService extends GetxService {
  final ApiClient _apiClient = Get.find<ApiClient>();
  final RxBool isBusy = false.obs;

  // Generic method to handle API responses with proper parsing
  Future<APIBaseResponse<T>> request<T>({
    required String endpoint,
    required String method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) async {
    try {
      isBusy.value = true;

      Response response;
      switch (method.toLowerCase()) {
        case 'get':
          response = await _apiClient.get(endpoint, query: query);
          break;
        case 'post':
          response = await _apiClient.post(endpoint, body, query: query);
          break;
        case 'patch':
          response = await _apiClient.patch(endpoint, body, query: query);
          break;
        case 'put':
          response = await _apiClient.put(endpoint, body, query: query);
          break;
        case 'delete':
          response = await _apiClient.delete(endpoint, query: query);
          break;
        case 'delete_with_body':
          response = await _apiClient.request(endpoint, 'DELETE' ,body: body, query: query);
          break;
        default:
          return APIBaseResponse.error('Invalid method: $method', 0);
      }

      if (response.hasError) {
        return _handleErrorResponse(response);
      }

      final jsonResponse = response.body;
      return APIBaseResponse<T>.fromJson(jsonResponse, fromJson, response.statusCode??0);

    } catch (e) {
      return APIBaseResponse.error('Request failed: $e', 1);
    } finally {
      isBusy.value = false;
    }
  }

  APIBaseResponse<T> _handleErrorResponse<T>(Response response) {
    switch (response.statusCode) {
      case 401:
      // Unauthorized - the authenticator will handle token refresh
        return APIBaseResponse.error(response.body['message'] ??'Unauthorized access', 401);
      case 404:
        return APIBaseResponse.error(response.body['message'] ??'Resource not found', 404);
      case 500:
        return APIBaseResponse.error('Server error', 500);
      default:
        return APIBaseResponse.error('Error: ${response.body['message'] ??response.statusText}', response.statusCode??0);
    }
  }

  Future<APIBaseResponse<T>> get<T>({
    required String endpoint,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'get',
      query: query,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> post<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'post',
      body: body,
      query: query,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> patch<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'patch',
      body: body,
      query: query,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> put<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'put',
      body: body,
      query: query,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> delete<T>({
    required String endpoint,
    Map<String, dynamic>? query,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'delete',
      query: query,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> deleteWithBody<T>({
    required String endpoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
    required T Function(dynamic) fromJson,
  }) {
    return request<T>(
      endpoint: endpoint,
      method: 'delete_with_body',
      query: query,
      body: body,
      fromJson: fromJson,
    );
  }

  Future<APIBaseResponse<T>> uploadFile<T>({
    required String endpoint,
    required String fieldName,
    required String fileName,
    required Uint8List fileBytes,
    Map<String, String>? additionalFields,
    String method = 'PUT',
    required T Function(dynamic) fromJson,
  }) async {
    try {
      isBusy.value = true;

      final token = SharedPreferenceService.getString(PreferenceKeys.TOKEN);

      // Create form data
      final formData = FormData({
        fieldName: MultipartFile(fileBytes, filename: fileName),
      });

      // Add additional fields if provided
      if (additionalFields != null) {
        for (var entry in additionalFields.entries) {
          formData.fields.add(MapEntry(entry.key, entry.value));
        }
      }

      // Set headers
      final headers = <String, String>{};
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }

      Response response;
      switch (method.toUpperCase()) {
        case 'POST':
          response = await _apiClient.post(endpoint, formData, headers: headers);
          break;
        case 'PUT':
          response = await _apiClient.put(endpoint, formData, headers: headers);
          break;
        case 'PATCH':
          response = await _apiClient.patch(endpoint, formData, headers: headers);
          break;
        default:
          return APIBaseResponse.error('Unsupported method for file upload: $method', 0);
      }

      if (response.hasError) {
        return APIBaseResponse.error('Upload failed: ${response.body['message'] ?? response.statusText}', response.statusCode ?? 0);
      }

      return APIBaseResponse<T>.fromJson(response.body, fromJson, response.statusCode ?? 0);

    } catch (e) {
      return APIBaseResponse.error('Upload failed: $e', 1);
    } finally {
      isBusy.value = false;
    }
  }
}