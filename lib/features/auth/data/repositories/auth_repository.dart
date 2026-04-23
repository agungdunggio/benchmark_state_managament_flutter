import 'package:riverpod_state_management_test/features/auth/data/data_source/login_remote_data_source.dart';
import 'package:riverpod_state_management_test/features/auth/domain/entities/user_entity.dart';
import 'package:riverpod_state_management_test/features/auth/domain/interfaces/auth_interface.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository(this._loginRemoteDataSource);

  final LoginRemoteDataSource _loginRemoteDataSource;

  @override
  Future<UserEntity> login(String username, String password) async {
    final loginModel = await _loginRemoteDataSource.login(username, password);
    return UserEntity(
      id: loginModel.id,
      username: loginModel.username,
      email: loginModel.email,
      firstName: loginModel.firstName,
      lastName: loginModel.lastName,
      gender: loginModel.gender,
      image: loginModel.image,
    );
  }
}
