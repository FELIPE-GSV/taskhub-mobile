import 'package:dio/dio.dart';
import 'package:taskhub_mobile/services/api/api.dart';

class Authentication {
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await api.post(
        '/login/',
        data: {"email": email, "password": password},
      );
      return response.data;
    } on DioException {
      rethrow;
    }
  }
}
