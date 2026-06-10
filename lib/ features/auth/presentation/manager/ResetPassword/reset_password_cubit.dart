import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/auth_repo.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final AuthRepo repo;

  ResetPasswordCubit(this.repo) : super(ResetPasswordInitial());

  Future<void> resetPassword({
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    emit(ResetPasswordLoading());

    try {
      final message = await repo.resetPassword(
        token: token,
        password: password,
        confirmPassword: confirmPassword,
      );

      emit(ResetPasswordSuccess(message));
    } catch (e) {
      final clean = e.toString().replaceFirst("Exception: ", "");
      emit(ResetPasswordFailure(clean));
    }
  }
}