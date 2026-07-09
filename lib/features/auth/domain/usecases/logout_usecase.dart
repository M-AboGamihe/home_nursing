import 'package:dartz/dartz.dart';
import 'package:home_nursing/core/errors/failures.dart';
import 'package:home_nursing/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<Either<Failure, Unit>> call() {
    return repository.logout();
  }
}
