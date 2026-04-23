import 'package:riverpod_state_management_test/features/auth/domain/entities/user_entity.dart';

abstract class IAuthRepository {
  Future<UserEntity> login(String username, String password);
}
