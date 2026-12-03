import 'package:dio/dio.dart';
import 'user_repository.dart';
import '../model/user.dart';

class UserRepositoryImpl implements UserRepository {
  final Dio _dio;

  UserRepositoryImpl(this._dio);

  // Dioはデフォルトでは、HTTPステータスコードが正常範囲外の場合に DioException を発生させます。
  @override
  Future<List<User>> getUsers() async {
    final response = await _dio.get<List<dynamic>>(
      'https://jsonplaceholder.typicode.com/users',
    );

    return response.data!.map((item) {
      return User.fromJson(item as Map<String, dynamic>);
    }).toList();
  }
}