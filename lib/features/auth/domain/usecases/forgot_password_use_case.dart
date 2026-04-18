import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  const ForgotPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, String>> call({required String email}) {
    return _repository.forgotPassword(email: email);
  }
}
