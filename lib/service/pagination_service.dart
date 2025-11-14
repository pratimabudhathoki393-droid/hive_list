import 'package:dio/dio.dart';
import '../models/pagination_model.dart';

class PaginationService {
  final Dio _dio;

  PaginationService([Dio? dio]) : _dio = dio ?? Dio();

  Future<List<PaginationModel>> fetchPosts() async {
    try {
      final response =
          await _dio.get('https://jsonplaceholder.typicode.com/posts');

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((e) => PaginationModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      print("PaginationService error: $e");
      return [];
    }
  }
}
