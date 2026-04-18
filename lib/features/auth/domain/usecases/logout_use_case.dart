import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, String>> call() {
    return _repository.logout();
  }
}
