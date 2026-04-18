import 'package:dio/dio.dart';
import 'package:erade_academy_app/core/constants/app_api.dart';
import 'package:erade_academy_app/core/constants/app_keys.dart';
import 'package:erade_academy_app/core/services/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({required SecureStorageService secureStorageService})
    : _secureStorageService = secureStorageService;

  final SecureStorageService _secureStorageService;

  static const Set<String> _protectedPaths = {AppApi.user, AppApi.logout};

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Accept'] = 'application/json';

    if (_protectedPaths.contains(options.path) &&
        options.headers['Authorization'] == null) {
      final token = await _secureStorageService.read(AppKeys.authToken);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }
}
