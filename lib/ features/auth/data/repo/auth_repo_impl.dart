import 'package:customerapp/core/network/api_service.dart';
import 'package:dio/dio.dart';
import '../model/login_response.dart';
import '../model/register_response.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiService apiService;

  AuthRepoImpl(this.apiService);

  @override
  Future<RegisterResponse> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
    required String userType,
  }) async {
    try {
      final response = await apiService.post(
        url: "/api/register",
        data: {
          "first_name": firstName,
          "last_name": lastName,
          "phone": "+963$phone",
          "password": password,
          "user_type": userType,
        },
      );

      return RegisterResponse.fromJson(response.data);
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return RegisterResponse.fromJson(data);
      }
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, String>> verifyPhoneCode({
    required String phone,
    required String code,
  }) async {
    try {
      final response = await apiService.post(
        url: "/api/verify-phone",
        data: {
          "phone": "+963$phone",
          "code": code,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final message =
          data["message"]?.toString() ?? "تم التحقق من الرمز بنجاح.";

      if (data["success"] == true) {
        final payload = data["data"] as Map<String, dynamic>?;
        final token = payload?["token"]?.toString() ??
            payload?["reset_token"]?.toString() ??
            "";

        return {
          "message": message,
          "token": token,
        };
      }

      throw Exception(message);
    } on DioException catch (e) {
      final errorBody = e.response?.data;
      if (errorBody is Map<String, dynamic>) {
        final validationErrors = errorBody["errors"];
        if (validationErrors is Map<String, dynamic>) {
          for (final value in validationErrors.values) {
            if (value is List && value.isNotEmpty) {
              throw Exception(value.first.toString());
            }
          }
        }

        final message = errorBody["message"]?.toString();
        throw Exception(message ?? "فشل التحقق من الرمز.");
      }

      throw Exception("فشل التحقق من الرمز.");
    }
  }

  @override
  Future<String> resendCode({required String phone}) async {
    final response = await apiService.post(
      url: "/api/resend-code",
      data: {
        //"phone": phone,
        "phone": "+963$phone",
      },
    );

    return response.data["message"] ?? "تم إعادة إرسال الرمز";
  }

  @override
  Future<LoginResponse> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await apiService.post(
        url: "/api/login",
        data: {
          "phone": "+963$phone",
          "password": password,
        },
      );

   return LoginResponse.fromJson(response.data);

} on DioException catch (e) {
  final data = e.response?.data;

  if (data is Map<String, dynamic>) {
    final message = data["message"]?.toString();

    if (e.response?.statusCode == 401) {
      throw Exception(message ?? "رقم الهاتف أو كلمة المرور غير صحيحة");
    }

    throw Exception(message ?? "فشل تسجيل الدخول");
  }

  throw Exception("تحقق من الاتصال بالإنترنت");
}
  }
  // @override
  // Future<LoginResponse> login({
  //   required String phone,
  //   required String password,
  // }) async {
  //   final response = await apiService.post(
  //     url: "/api/login",
  //     data: {
  //       "phone": "+963$phone",
  //       "password": password,
  //     },
  //   );

  //   final data = response.data;

  //   if (data["success"] == true) {
  //     return LoginResponse.fromJson(data);
  //   } else {
  //     throw Exception(data["message"]);
  //   }
  // }

  @override
  Future<void> logout() async {
    await apiService.post(
      url: "/api/logout",
      data: {},
    );
  }

  @override
  Future<String> forgotPassword({
    required String phone,
  }) async {
    final response = await apiService.post(
      url: "/api/forgot-password",
      data: {
        "phone": "+963$phone",
      },
    );

    final data = response.data;

    if (data["success"] == true) {
      return data["message"] ?? "تم الإرسال بنجاح";
    } else {
      throw Exception(data["message"] ?? "فشل العملية");
    }
  }

  @override
  Future<Map<String, String>> verifyResetCode({
    required String phone,
    required String code,
  }) async {
    try {
      final response = await apiService.post(
        url: "/api/verify-reset-code",
        data: {
          "phone": "+963$phone",
          "code": code,
        },
      );

      final data = response.data as Map<String, dynamic>;

      if (data["success"] == true) {
        final token = (data["data"] as Map<String, dynamic>)["reset_token"];

        return {
          "message": data["message"],
          "token": token.toString(),
        };
      }

      throw Exception(data["message"]);
    } on DioException catch (e) {
      final message = e.response?.data["message"];
      throw Exception(message ?? "فشل التحقق من الرمز");
    }
  }

  @override
  Future<String> resetPassword({
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await apiService.post(
        url: "/api/reset-password",
        data: {
          "reset_token": token,
          "password": password,
          "password_confirmation": confirmPassword,
        },
      );

      final data = response.data;

      if (data["success"] == true) {
        return data["message"] ?? "تم تغيير كلمة السر بنجاح";
      }

      throw Exception(data["message"]);
    } on DioException catch (e) {
      final error = e.response?.data;

      if (error is Map<String, dynamic>) {
        if (error["errors"] != null) {
          final errors = error["errors"] as Map<String, dynamic>;
          final firstError = errors.values.first;

          if (firstError is List && firstError.isNotEmpty) {
            throw Exception(firstError.first);
          }
        }

        throw Exception(error["message"]);
      }

      throw Exception("فشل تغيير كلمة السر");
    }
  }
}
