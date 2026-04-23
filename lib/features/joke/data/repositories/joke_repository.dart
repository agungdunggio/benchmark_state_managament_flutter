import 'package:riverpod_state_management_test/features/joke/data/data_sources/joke_remote_data_sources.dart';
import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';
import 'package:riverpod_state_management_test/features/joke/domain/interfaces/joke_interface.dart';

class JokeRepository implements IJokeRepository {
  const JokeRepository(this._remoteDataSource);

  final JokeRemoteDataSource _remoteDataSource;

  @override
  Future<JokeEntity> getRandomJoke() {
    return _remoteDataSource.fetchRandomJoke();
  }
}
