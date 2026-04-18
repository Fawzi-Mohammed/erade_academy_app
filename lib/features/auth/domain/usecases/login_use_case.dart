import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_response.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthResponse>> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}
