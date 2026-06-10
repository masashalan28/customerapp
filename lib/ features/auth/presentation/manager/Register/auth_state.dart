import 'package:customerapp/%20features/auth/data/model/register_response.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final RegisterResponse response;

  AuthSuccess(this.response);
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}

class AuthLoginSuccess extends AuthState {
  final String token;
  AuthLoginSuccess(this.token);
}
