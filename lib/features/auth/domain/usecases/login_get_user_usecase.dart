import 'package:riverpod_state_management_test/features/auth/domain/entities/user_entity.dart';
import 'package:riverpod_state_management_test/features/auth/domain/interfaces/auth_interface.dart';

class LoginGetUserUseCase {
  const LoginGetUserUseCase(this._repository);

  final IAuthRepository _repository;

  Future<UserEntity> call(String username, String password) async {
    return _repository.login(username, password);
  }
}
