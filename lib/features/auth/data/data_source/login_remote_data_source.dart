import 'package:dio/dio.dart';
import 'package:riverpod_state_management_test/features/auth/data/model/login_model.dart';

class LoginRemoteDataSource {
  final Dio _dio;

  LoginRemoteDataSource(this._dio);

  Future<LoginModel> login(String username, String password) async {
    final response = await _dio.post(
      'https://dummyjson.com/auth/logn',
      data: {'username': username, 'password': password},
      options: Options(contentType: Headers.jsonContentType),
    );
    return LoginModel.fromJson(response.data);
  }
}
