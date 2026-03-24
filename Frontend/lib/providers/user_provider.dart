import 'package:dio/dio.dart';

import '../client/dio_client.dart';
import '../models/user.dart';

class ApiUserService{

  Future<User> getProfile(String token) async {
    Dio dio = DioClient().dio;

    final response = await dio.get(
      'profile',
      options: Options(headers: {
        "Authorization": "Bearer $token"
      }),
    );

    return User.fromJson(response.data['data']);
  }

  Future<User> updateProfile(
      String token, String name, String email) async {
    Dio dio = DioClient().dio;

    try {
      final response = await dio.put(
        'profile',
        data: {
          'name': name,
          'email': email,
        },
        options: Options(headers: {
          "Authorization": "Bearer $token"
        }),
      );

      return User.fromJson(response.data['data']);

    } on DioException catch (e) {

      /// 🔥 إذا في Validation Errors من Laravel
      if (e.response?.statusCode == 422) {
        final errors = e.response?.data['errors'];

        if (errors != null && errors.isNotEmpty) {
          /// خذ أول error فقط
          final firstError = errors.values.first[0];
          throw Exception(firstError);
        }
      }

      /// 🔥 رسالة عامة
      throw Exception(e.response?.data['message'] ?? "Something went wrong ❌");
    }
  }

  Future<void> changePassword(
      String token,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      ) async {
    Dio dio = DioClient().dio;

    try {
      await dio.put(
        'profile/password',
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
          'new_password_confirmation': confirmPassword,
        },
        options: Options(headers: {
          "Authorization": "Bearer $token"
        }),
      );

    } on DioException catch (e) {

      if (e.response?.statusCode == 422) {
        final errors = e.response?.data['errors'];

        if (errors != null && errors.isNotEmpty) {
          final firstError = errors.values.first[0];
          throw Exception(firstError);
        }
      }

      throw Exception(e.response?.data['message'] ?? "Password change failed ❌");
    }
  }


}