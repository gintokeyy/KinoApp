import 'package:get_it/get_it.dart';
import 'core/security/secure_storage.dart';
import 'features/auth/data/datasources/remote_datasource.dart';
import 'features/auth/data/repositories/auth_controller.dart';
import 'features/auth/domain/repos/auth_repo.dart';
import 'features/auth/domain/use_cases/callback.dart';
import 'features/auth/domain/use_cases/checkauth.dart';
import 'features/auth/domain/use_cases/getauth_url.dart';
import 'features/auth/domain/use_cases/logout.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final instance = GetIt.instance;

Future<void> dependancySetUp() async {
  instance.registerLazySingleton<SecureStorage>(() => SecureStorage());

  instance.registerLazySingleton<RemoteDataSource>(
      () => RemoteDataSourceImplement(instance()));

  instance.registerLazySingleton<AuthRepo>(
      () => AuthController(instance(), instance()));

  instance.registerLazySingleton(() => GetAuthUrl(instance()));

  instance.registerLazySingleton(() => HandleCallback(instance()));

  instance.registerLazySingleton(() => CheckAuth(instance()));

  instance.registerLazySingleton(() => Logout(instance()));

  instance.registerFactory(() => AuthBloc(
      getAuthUrl: instance(),
      handleCallback: instance(),
      checkAuthUserCase: instance(),
      logout: instance()));
}
