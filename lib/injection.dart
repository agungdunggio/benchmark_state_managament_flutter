import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_state_management_test/features/auth/data/data_source/login_remote_data_source.dart';
import 'package:riverpod_state_management_test/features/auth/data/repositories/auth_repository.dart';
import 'package:riverpod_state_management_test/features/auth/domain/interfaces/auth_interface.dart';
import 'package:riverpod_state_management_test/features/auth/domain/usecases/login_get_user_usecase.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_bloc.dart';
import 'package:riverpod_state_management_test/features/joke/data/data_sources/joke_remote_data_sources.dart';
import 'package:riverpod_state_management_test/features/joke/data/repositories/joke_repository.dart';
import 'package:riverpod_state_management_test/features/joke/domain/interfaces/joke_interface.dart';
import 'package:riverpod_state_management_test/features/joke/domain/usecases/get_random_joke_usecase.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/bloc/bloc/joke_bloc.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<Dio>(() => Dio());

  locator.registerLazySingleton<JokeRemoteDataSource>(
    () => JokeRemoteDataSource(locator<Dio>()),
  );

  locator.registerLazySingleton<IJokeRepository>(
    () => JokeRepository(locator<JokeRemoteDataSource>()),
  );

  locator.registerLazySingleton<GetRandomJokeUseCase>(
    () => GetRandomJokeUseCase(locator<IJokeRepository>()),
  );

  locator.registerFactory<JokeBloc>(
    () => JokeBloc(locator<GetRandomJokeUseCase>()),
  );

  locator.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSource(locator<Dio>()),
  );

  locator.registerLazySingleton<IAuthRepository>(
    () => AuthRepository(locator<LoginRemoteDataSource>()),
  );

  locator.registerLazySingleton<LoginGetUserUseCase>(
    () => LoginGetUserUseCase(locator<IAuthRepository>()),
  );

  locator.registerFactory<LoginBloc>(
    () => LoginBloc(locator.get<LoginGetUserUseCase>()),
  );
}