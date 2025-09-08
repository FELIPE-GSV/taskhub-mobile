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
    } on DioException catch (error) {
      if (error.response != null) {
        throw error.response!.data["detail"];
      }
      throw "error";
    } catch (error) {
      throw {'error': error};
    }
  }

  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String firstName,
    String lastName,
  ) async {
    try {
      final response = await api.post(
        '/user/',
        data: {
          "email": email,
          "password": password,
          "first_name": firstName,
          "last_name": lastName,
        },
      );
      return response.data;
    } on DioException catch (error) {
      if (error.response != null) {
        if (error.response!.data["email"]?.length > 0) {
          throw "Já existe esse email cadastrado.";
        }
        throw "error";
      }
      throw "error";
    } catch (error) {
      throw {'error': error};
    }
  }
}
