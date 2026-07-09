import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:home_nursing/core/errors/failures.dart';
import 'package:home_nursing/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserModel>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  });

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, UserModel>> getCurrentUser();

  Future<Either<Failure, bool>> isLoggedIn();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDatasource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = result.user!.uid;

      final doc = await firestore.collection('users').doc(uid).get();

      return Right(UserModel.fromJson(doc.data()!, uid));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    try {
      final result = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = result.user!.uid;

      final user = UserModel(
        id: uid,
        name: name,
        email: email,
        phone: phone,
        role: role,
      );

      await firestore.collection('users').doc(uid).set(user.toJson());

      return Right(user);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await firebaseAuth.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() async {
    try {
      final user = firebaseAuth.currentUser;

      if (user == null) {
        return Left(AuthFailure("No user logged in"));
      }

      final doc = await firestore.collection('users').doc(user.uid).get();

      if (!doc.exists || doc.data() == null) {
        return Left(AuthFailure("User not found"));
      }

      return Right(UserModel.fromJson(doc.data()!, user.uid));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final user = firebaseAuth.currentUser;

      if (user == null) {
        return const Right(false);
      }

      final doc = await firestore.collection('users').doc(user.uid).get();

      if (!doc.exists) {
        return const Right(false);
      }

      return const Right(true);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
