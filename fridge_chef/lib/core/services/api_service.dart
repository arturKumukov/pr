import 'package:dio/dio.dart';

class ApiService {
  final Dio httpClient;
  final String baseUrl;

  ApiService({required this.httpClient, required this.baseUrl});

  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? query}) async {
    return httpClient.get<T>(
      '$baseUrl$path',
      queryParameters: query,
    );
  }

  Future<Response<T>> post<T>(String path, {Object? data}) async {
    return httpClient.post<T>(
      '$baseUrl$path',
      data: data,
    );
  }
}


