import 'package:dartz/dartz.dart';
import 'package:home_nursing/core/errors/failures.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
  }) {
    return repository.register(
      email: email,
      password: password,
      name: '',
      phone: '',
      role: '',
    );
  }
}
