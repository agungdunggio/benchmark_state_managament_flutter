import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:riverpod_state_management_test/features/auth/domain/usecases/login_get_user_usecase.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_event.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginGetUserUseCase _loginGetUserUseCase;

  LoginBloc(this._loginGetUserUseCase) : super(LoginInitial()) {


    on<LoginRequested>((event, emit) async {
      emit(LoginLoading());
      try {
        final user = await _loginGetUserUseCase.call(event.username, event.password);
        emit(LoginSuccess(user: user));
      } 
      catch (e) {
        emit(LoginFailure(error: e.toString()));
      }
    },
  );
}
}