import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_response.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthResponse>> call({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  }) {
    return _repository.register(
      name: name,
      username: username,
      email: email,
      phoneNumber: phoneNumber,
      academicStatus: academicStatus,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }
}
