import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();
  final String baseUrl = "https://69dde991410caa3d47ba3412.mockapi.io/";

  Future<void> send(String endpoint, Map<String, dynamic> data) async {
    try {
      final Response response = await dio.post("$baseUrl$endpoint", data: data);
      print(response);
    } catch (e) {
      print("Dio error: $e");
    }
  }
}