import 'package:dartz/dartz.dart';

import 'package:home_nursing/core/errors/failures.dart';
import 'package:home_nursing/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:home_nursing/features/auth/domain/entities/user_entity.dart';
import 'package:home_nursing/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    return await remoteDatasource.login(email: email, password: password);
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    return await remoteDatasource.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
      role: role,
    );
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    return await remoteDatasource.logout();
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    return await remoteDatasource.getCurrentUser();
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    final result = await remoteDatasource.getCurrentUser();

    return result.fold(
      (failure) => Left(failure),
      (user) => Right(user as bool),
    );
  }
}
