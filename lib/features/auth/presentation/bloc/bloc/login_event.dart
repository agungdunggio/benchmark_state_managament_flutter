abstract class LoginEvent {}

class LoginRequested extends LoginEvent {
  LoginRequested({required this.username, required this.password});

  final String username;
  final String password;
}