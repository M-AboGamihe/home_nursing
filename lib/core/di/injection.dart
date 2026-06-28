import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  /// -------------------------
  /// Core Services
  /// -------------------------

  // Example: sl.registerLazySingleton(() => ApiClient());

  /// -------------------------
  /// External (Firebase, etc.)
  /// -------------------------

  // Example: sl.registerLazySingleton(() => FirebaseAuth.instance);

  /// -------------------------
  /// Repositories
  /// -------------------------

  // Example:
  // sl.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(sl()),
  // );

  /// -------------------------
  /// BLoCs / Cubits
  /// -------------------------

  // Example:
  // sl.registerFactory(() => AuthCubit(sl()));
}
