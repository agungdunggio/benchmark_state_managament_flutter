import 'package:dio/dio.dart';
import 'package:riverpod_state_management_test/features/joke/data/models/joke_model.dart';

class JokeRemoteDataSource {
  JokeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<JokeModel> fetchRandomJoke() async {
    final response = await _dio.get<Map<String, Object?>>(
      'https://official-joke-api.appspot.com/random_joke',
    );
    return JokeModel.fromJson(response.data!);
  }
}
