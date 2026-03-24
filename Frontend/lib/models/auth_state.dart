import '../models/user.dart';

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;
  final String? token;

  AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.token
  });

  AuthState copyWith({
    User? user,
    String? token,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      token: token ?? this.token,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}