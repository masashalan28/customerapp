import '../model/login_response.dart';
import '../model/register_response.dart';

abstract class AuthRepo {
  Future<RegisterResponse> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
    required String userType,
  });
  Future<Map<String, String>> verifyPhoneCode({
    required String phone,
    required String code,
  });
  Future<String> resendCode({required String phone});

  Future<LoginResponse> login({
    required String phone,
    required String password,
  });

  Future<void> logout();

  Future<String> forgotPassword({
    required String phone,
  });
Future<Map<String, String>> verifyResetCode({
  required String phone,
  required String code,
});
Future<String> resetPassword({
  required String token,
  required String password,
  required String confirmPassword,
});
}
