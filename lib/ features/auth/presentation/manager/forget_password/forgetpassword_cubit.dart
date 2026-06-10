import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/auth_repo.dart';
import 'forgetpassword_state.dart';
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final AuthRepo authRepo;

  ForgetPasswordCubit(this.authRepo)
      : super(ForgetPasswordInitial());

  Future<void> sendCode(String phone) async {
    emit(ForgetPasswordLoading());

    try {
      final message = await authRepo.forgotPassword(phone: phone);
      emit(ForgetPasswordSuccess(message));
    } catch (e) {
      emit(ForgetPasswordFailure(e.toString().replaceFirst("Exception: ", "")));
    }
  }
}