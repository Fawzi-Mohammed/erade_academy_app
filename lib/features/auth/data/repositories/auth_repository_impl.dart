import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:erade_academy_app/core/constants/app_keys.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/core/network/dio_error_message.dart';
import 'package:erade_academy_app/core/services/secure_storage_service.dart';
import 'package:erade_academy_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_response.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_user.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureStorageService secureStorageService,
  }) : _remoteDataSource = remoteDataSource,
       _secureStorageService = secureStorageService;

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorageService;

  @override
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.login(
        email: email,
        password: password,
      );

      if (!_hasValidAuthPayload(result)) {
        return left(
          const Failure(
            'Unable to complete login due to an invalid server response.',
          ),
        );
      }

      await _secureStorageService.write(AppKeys.authToken, result.token);

      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to login right now.'));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> register({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final result = await _remoteDataSource.register(
        name: name,
        username: username,
        email: email,
        phoneNumber: phoneNumber,
        academicStatus: academicStatus,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      if (!_hasValidAuthPayload(result)) {
        return left(
          const Failure(
            'Unable to complete sign up due to an invalid server response.',
          ),
        );
      }

      await _secureStorageService.write(AppKeys.authToken, result.token);

      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to register right now.'));
    }
  }

  @override
  Future<Either<Failure, String>> forgotPassword({
    required String email,
  }) async {
    try {
      final result = await _remoteDataSource.forgotPassword(email: email);
      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to send reset link right now.'));
    }
  }

  @override
  Future<Either<Failure, String>> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final result = await _remoteDataSource.resetPassword(
        token: token,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to reset password right now.'));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> getAuthenticatedUser() async {
    try {
      final token = await _secureStorageService.read(AppKeys.authToken);
      if (token == null || token.isEmpty) {
        return left(
          const Failure('Your session has expired. Please sign in again.'),
        );
      }

      final result = await _remoteDataSource.getAuthenticatedUser();

      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to fetch user data right now.'));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      final token = await _secureStorageService.read(AppKeys.authToken);
      if (token == null || token.isEmpty) {
        return left(
          const Failure('Your session has expired. Please sign in again.'),
        );
      }

      final result = await _remoteDataSource.logout();
      await _secureStorageService.delete(AppKeys.authToken);

      return right(result);
    } on DioException catch (exception) {
      return left(Failure(DioErrorMessage.fromException(exception)));
    } catch (_) {
      return left(const Failure('Unable to logout right now.'));
    }
  }

  bool _hasValidAuthPayload(AuthResponse response) {
    return response.token.trim().isNotEmpty && response.user.id > 0;
  }
}
