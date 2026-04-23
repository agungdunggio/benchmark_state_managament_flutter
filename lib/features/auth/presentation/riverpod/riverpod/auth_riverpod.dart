import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management_test/features/auth/data/data_source/login_remote_data_source.dart';
import 'package:riverpod_state_management_test/features/auth/data/repositories/auth_repository.dart';
import 'package:riverpod_state_management_test/features/auth/domain/entities/user_entity.dart';
import 'package:riverpod_state_management_test/features/auth/domain/interfaces/auth_interface.dart';
import 'package:riverpod_state_management_test/features/auth/domain/usecases/login_get_user_usecase.dart';

final authDioProvider = Provider<Dio>((ref) {
  return Dio();
});

final loginRemoteDataSourceProvider = Provider<LoginRemoteDataSource>((ref) {
  return LoginRemoteDataSource(ref.watch(authDioProvider));
});

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepository(ref.watch(loginRemoteDataSourceProvider));
});

final loginGetUserUseCaseProvider = Provider<LoginGetUserUseCase>((ref) {
  return LoginGetUserUseCase(ref.watch(authRepositoryProvider));
});

class LoginController extends AsyncNotifier<UserEntity?> {
  @override
  Future<UserEntity?> build() async => null;

  Future<void> login({
    required String username,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(loginGetUserUseCaseProvider).call(username, password),
    );
  }
}

final loginControllerProvider =
    AsyncNotifierProvider.autoDispose<LoginController, UserEntity?>(
      LoginController.new,
    );
