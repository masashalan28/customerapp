import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo/auth_repo.dart';
import 'verify_phone_state.dart';

class VerifyPhoneCubit extends Cubit<VerifyPhoneState> {
  final AuthRepo repo;

  VerifyPhoneCubit(this.repo) : super(VerifyInitial());

  Future<void> verifyPhoneCode({
    required String phone,
    required String code,
  }) async {
    emit(VerifyLoading());

    try {
      final result = await repo.verifyPhoneCode(
        phone: phone,
        code: code,
      );

      emit(VerifySuccess(
        result["message"] ?? "تم التحقق من الرمز بنجاح.",
        result["token"] ?? "",
      ));
    } catch (e) {
      final cleanMessage = e.toString().replaceFirst("Exception: ", "");
      emit(VerifyFailure(
          cleanMessage.isEmpty ? "حدث خطأ غير متوقع" : cleanMessage));
    }
  }

  Future<void> resendCode({required String phone}) async {
    emit(VerifyLoading());

    try {
      final message = await repo.resendCode(phone: phone);

      emit(VerifyResendSuccess(message));
    } catch (e) {
      emit(VerifyFailure("فشل إعادة إرسال الرمز"));
    }
  }

  Future<void> verifyResetCode({
    required String phone,
    required String code,
  }) async {
    emit(VerifyLoading());

    try {
      final result = await repo.verifyResetCode(
        phone: phone,
        code: code,
      );

      emit(VerifySuccess(
        result["message"] ?? "",
        result["token"] ?? "",
      ));
    } catch (e) {
      emit(VerifyFailure(e.toString()));
    }
  }
}
