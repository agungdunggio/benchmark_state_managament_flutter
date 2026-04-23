import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';

abstract class JokeState {}

class JokeInitial extends JokeState {}

class JokeLoading extends JokeState {}

class JokeLoaded extends JokeState {
  final JokeEntity joke;
  JokeLoaded(this.joke);
}

class JokeError extends JokeState {
  final String message;
  JokeError(this.message);
}