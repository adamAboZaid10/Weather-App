import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  final String baseUrl =
      'https://api.weatherapi.com/v1/current.json?key=5ead31e503254f79820131506252311&';
  ApiService(this._dio);

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    try {
      final response = await _dio.get('$baseUrl$endpoint');
      return response.data;
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }
}
