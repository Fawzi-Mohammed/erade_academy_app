import 'package:dartz/dartz.dart';
import 'package:erade_academy_app/core/errors/failure.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_user.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';

class GetAuthenticatedUserUseCase {
  const GetAuthenticatedUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthUser>> call() {
    return _repository.getAuthenticatedUser();
  }
}
