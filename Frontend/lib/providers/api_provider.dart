import 'package:dio/dio.dart';

class ApiServices {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2:8000/api',
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer 1|jkGSTFKDWkTkmCL6MQQFLKXplncRGXSg6kEoWOch279ebb9f',
      },
    ),
  );

  Future<Map<String, dynamic>> getProperties({int page = 1}) async {
    final response = await dio.get(
      '/properties',
      queryParameters: {'page': page},
    );

    return response.data;
  }
}
