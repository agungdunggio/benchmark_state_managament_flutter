import 'package:riverpod_state_management_test/features/auth/domain/entities/user_entity.dart';

sealed class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  LoginSuccess({required this.user});

  final UserEntity user;
}

class LoginFailure extends LoginState {
  LoginFailure({required this.error});

  final String error;
}