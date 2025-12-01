import 'package:dio/dio.dart';
import 'rest_client.dart';

class ApiService {
  ApiService._internal() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    client = RestClient(dio);
  }

  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  late final RestClient client;
}
