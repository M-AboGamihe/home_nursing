import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';
import 'package:home_nursing/features/auth/domain/usecases/login_usecase.dart';
import 'package:home_nursing/features/auth/domain/usecases/register_usecase.dart';
import 'package:home_nursing/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:home_nursing/features/auth/domain/usecases/logout_usecase.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.getCurrentUserUseCase,
    required this.logoutUseCase,
  }) : super(const AuthState());

  // 🔑 Login
  Future<void> login(String email, String password) async {
    emit(state.copyWith(isLoading: true, error: null));

    final result = await loginUseCase(email: email, password: password);

    result.fold(
      (failure) {
        emit(state.copyWith(isLoading: false, error: failure.message));
      },
      (user) {
        emit(
          state.copyWith(isLoading: false, user: user, isAuthenticated: true),
        );
      },
    );
  }

  // 🆕 Register
  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    emit(state.copyWith(isLoading: true, error: null));

    final result = await registerUseCase(
      name: name,
      email: email,
      phone: phone,
      password: password,
      role: role,
    );

    result.fold(
      (failure) {
        emit(state.copyWith(isLoading: false, error: failure.message));
      },
      (user) {
        emit(
          state.copyWith(isLoading: false, user: user, isAuthenticated: true),
        );
      },
    );
  }

  // 👤 Check session
  Future<void> checkAuth() async {
    final result = await getCurrentUserUseCase();

    result.fold(
      (failure) {
        emit(state.copyWith(isAuthenticated: false));
      },
      (user) {
        emit(state.copyWith(user: user, isAuthenticated: true));
      },
    );
  }

  // 🚪 Logout
  Future<void> logout() async {
    await logoutUseCase();

    emit(const AuthState(isAuthenticated: false, user: null));
  }
}
