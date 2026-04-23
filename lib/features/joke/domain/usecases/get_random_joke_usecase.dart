import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';
import 'package:riverpod_state_management_test/features/joke/domain/interfaces/joke_interface.dart';

class GetRandomJokeUseCase {
  const GetRandomJokeUseCase(this._repository);

  final IJokeRepository _repository;

  Future<JokeEntity> call() {
    return _repository.getRandomJoke();
  }
}
