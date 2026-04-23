import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management_test/features/joke/data/data_sources/joke_remote_data_sources.dart';
import 'package:riverpod_state_management_test/features/joke/data/repositories/joke_repository.dart';
import 'package:riverpod_state_management_test/features/joke/domain/entities/joke_entity.dart';
import 'package:riverpod_state_management_test/features/joke/domain/interfaces/joke_interface.dart';
import 'package:riverpod_state_management_test/features/joke/domain/usecases/get_random_joke_usecase.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

final jokeRemoteDataSourceProvider = Provider<JokeRemoteDataSource>((ref) {
  return JokeRemoteDataSource(ref.watch(dioProvider));
});

final jokeRepositoryProvider = Provider<IJokeRepository>((ref) {
  return JokeRepository(ref.watch(jokeRemoteDataSourceProvider));
});

final getRandomJokeUseCaseProvider = Provider<GetRandomJokeUseCase>((ref) {
  return GetRandomJokeUseCase(ref.watch(jokeRepositoryProvider));
});

final randomJokeProvider = FutureProvider.autoDispose<JokeEntity>((ref) async {
  return ref.watch(getRandomJokeUseCaseProvider).call();
});
