import 'package:dio/dio.dart';

class FormService {
  final Dio _dio = Dio();
  final String _url = "https://jsonplaceholder.typicode.com/posts"; // replace with your API

  Future<Map<String, dynamic>> submitForm({
    required String name,
    required String email,
    required String phone,
  }) async {
    final data = {
      "name": name,
      "email": email,
      "phone": phone,
    };

    final response = await _dio.post(_url, data: data);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data;
    } else {
      throw Exception("Failed to submit form: ${response.statusCode}");
    }
  }
}
