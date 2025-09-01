import 'package:dio/dio.dart';

final api = Dio(
  BaseOptions(
    baseUrl: "http://localhost:8000/api",
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  ),
);
