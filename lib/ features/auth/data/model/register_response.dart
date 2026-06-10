class RegisterResponse {
  final bool success;
  final String message;
  final int? userId;
  final String? phone;
  final Map<String, List<String>> errors;

  RegisterResponse({
    required this.success,
    required this.message,
    this.userId,
    this.phone,
    this.errors = const {},
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    final rawErrors = json['errors'];
    final parsedErrors = <String, List<String>>{};

    if (rawErrors is Map<String, dynamic>) {
      rawErrors.forEach((key, value) {
        if (value is List) {
          parsedErrors[key] = value.map((e) => e.toString()).toList();
        }
      });
    }

    final data = json['data'] as Map<String, dynamic>?;

    return RegisterResponse(
      success: json['success'] == true,
      message: json['message']?.toString() ?? 'Unknown error',
      userId: data?['user_id'] as int?,
      phone: data?['phone']?.toString(),
      errors: parsedErrors,
    );
  }
}
