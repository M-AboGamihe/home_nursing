import 'package:dartz/dartz.dart';
import 'package:home_nursing/core/errors/failures.dart';
import 'package:home_nursing/features/auth/domain/repositories/auth_repository.dart';

class IsLoggedInUseCase {
  final AuthRepository repository;

  IsLoggedInUseCase(this.repository);

  Future<Either<Failure, bool>> call() {
    return repository.isLoggedIn();
  }
}
