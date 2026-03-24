import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:your_property/models/user.dart';
import 'package:your_property/providers/property_provider.dart';
import 'package:your_property/screens/in_screen/login_screen.dart';
import 'package:your_property/screens/main_home_screen.dart';

import '../models/auth_state.dart';

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;
  final _storage = const FlutterSecureStorage();

  AuthNotifier(this.ref) : super(AuthState());

  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true, token: null, error: null);
    try {
      Dio dio = Dio();
      Response r = await dio.post(
        'http://10.0.2.2:8000/api/login',
        options: Options(headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        }),
        data: {
          "email": email,
          "password": password,
        },
      );

      final token = r.data['token'];
      final user = User.fromJson(r.data['user']);

      await _storage.write(key: 'token', value: token);

      state = state.copyWith(
        user: user,
        token: token,
        isLoading: false,
      );

      if (!context.mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } on DioException catch (e) {
      String errorMsg = "Login failed";
      if (e.response?.statusCode == 401) {
        errorMsg = "Invalid email or password";
      }
      state = state.copyWith(isLoading: false, error: errorMsg);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout(BuildContext context) async {
    final token = state.token;
    final apiService = ref.read(propertyProvider);

    try {
      if (token != null) {
        // 1️⃣ إخبار السيرفر بتسجيل الخروج
        await apiService.logout(token);
      }
    } catch (e) {
      print("Error during server logout: $e");
    } finally {
      // 2️⃣ حذف البيانات محلياً (دائماً يتم التنفيذ)
      await _storage.delete(key: 'token');
      state = AuthState();

      // 3️⃣ العودة لصفحة اللوجن
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false, // حذف كل الصفحات السابقة من الذاكرة
        );
      }
    }
  }
}
