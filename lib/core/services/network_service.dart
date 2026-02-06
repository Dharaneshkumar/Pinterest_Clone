import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NetworkService {
  final Dio _dio;

  NetworkService(this._dio);

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    // Basic error handling, can be expanded
    return Exception(e.message ?? 'Unknown network error');
  }
}

final networkServiceProvider = Provider<NetworkService>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.pexels.com/v1/', // Target Pexels API
      headers: {
        'Authorization': 'PASTE_YOUR_PEXELS_API_KEY_HERE', // User should replace this
      },
    ),
  );
  return NetworkService(dio);
});
