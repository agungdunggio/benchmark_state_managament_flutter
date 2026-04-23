import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';

abstract class IJokeRepository {
  Future<JokeEntity> getRandomJoke();
}
