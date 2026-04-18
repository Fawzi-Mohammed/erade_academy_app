import 'package:dio/dio.dart';
import 'package:erade_academy_app/core/constants/app_api.dart';
import 'package:erade_academy_app/features/auth/data/models/auth_response_model.dart';
import 'package:erade_academy_app/features/auth/data/models/auth_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> register({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  });

  Future<String> forgotPassword({required String email});

  Future<String> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  });

  Future<AuthUserModel> getAuthenticatedUser();

  Future<String> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      AppApi.login,
      data: {'email': email, 'password': password},
    );

    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AuthResponseModel> register({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _dio.post(
      AppApi.register,
      data: {
        'name': name,
        'username': username,
        'email': email,
        'phone_number': phoneNumber,
        'academic_status': academicStatus,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<String> forgotPassword({required String email}) async {
    final response = await _dio.post(
      AppApi.forgotPassword,
      data: {'email': email},
    );

    return _extractMessage(response.data);
  }

  @override
  Future<String> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _dio.post(
      AppApi.resetPassword,
      data: {
        'token': token,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    return _extractMessage(response.data);
  }

  @override
  Future<AuthUserModel> getAuthenticatedUser() async {
    final response = await _dio.get(AppApi.user);

    return AuthUserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<String> logout() async {
    final response = await _dio.post(AppApi.logout);

    return _extractMessage(response.data);
  }

  String _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) {
        return message;
      }
    }

    return 'Request completed successfully.';
  }
}
