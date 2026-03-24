import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:your_property/screens/main_home_screen.dart';
import '../models/user.dart';
import 'auth_notifier.dart';

final signupNotifierProvider =
    StateNotifierProvider<SignupNotifier, SignupState>((ref) {
  return SignupNotifier(ref);
});

class SignupState {
  final bool isLoading;
  final String? error;

  SignupState({this.isLoading = false, this.error});
}

class SignupNotifier extends StateNotifier<SignupState> {
  final Ref ref;
  SignupNotifier(this.ref) : super(SignupState());

  Future<void> signup({
    required String email,
    required String password,
    required String name,
    required String passwordConfirmation,
    required BuildContext context,
  }) async {
    state = SignupState(isLoading: true);

    try {
      Dio dio = Dio();

      Response response = await dio.post(
        'http://10.0.2.2:8000/api/register',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Content-Type": "application/json",
          },
        ),
        data: {
          "name": name,
          "email": email,
          "password": password,
          "password_confirmation": passwordConfirmation,
        },
      );

      final token = response.data['token'];
      final userData = response.data['user'];
      
      // ✅ 1. حفظ التوكن في الذاكرة الآمنة
      const storage = FlutterSecureStorage();
      await storage.write(key: 'token', value: token);

      // ✅ 2. تحديث الـ AuthNotifier ببيانات المستخدم الحقيقية
      final user = User.fromJson(userData);
      ref.read(authNotifierProvider.notifier).state = ref.read(authNotifierProvider).copyWith(
        token: token,
        user: user, // 👈 تم التعديل هنا ليتم تمرير كائن المستخدم
        isLoading: false,
      );

      state = SignupState(isLoading: false);

      if (!context.mounted) return;
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } on DioException catch (e) {
      String errorMsg = "Registration failed";
      if (e.response?.statusCode == 422) {
        final errors = e.response?.data['errors'];
        errorMsg = errors != null ? errors.values.first[0] : "Invalid data";
      }
      
      state = SignupState(isLoading: false, error: errorMsg);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
    } catch (e) {
      state = SignupState(isLoading: false, error: e.toString());
    }
  }
}
