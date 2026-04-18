import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_response.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponse>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthResponse>> register({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, String>> forgotPassword({required String email});

  Future<Either<Failure, String>> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, AuthUser>> getAuthenticatedUser();

  Future<Either<Failure, String>> logout();
}
