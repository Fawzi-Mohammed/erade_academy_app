import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase {
  const ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, String>> call({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) {
    return _repository.resetPassword(
      token: token,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }
}
