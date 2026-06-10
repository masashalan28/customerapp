import 'package:customerapp/core/cubits/token_cubit/token_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/local_storage.dart';
import '../../../data/repo/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  final TokenCubit tokenCubit;
  AuthCubit(this.authRepo, this.tokenCubit) : super(AuthInitial());

  Future<void> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
    required String userType,
  }) async {
    emit(AuthLoading());

    try {
      final result = await authRepo.register(
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        password: password,
        userType: userType,
      );

      if (result.success) {
        emit(AuthSuccess(result));
        return;
      }

      if (result.errors.isNotEmpty) {
        final firstError = result.errors.values.first;
        if (firstError.isNotEmpty) {
          emit(AuthError(firstError.first));
          return;
        }
      }

      emit(AuthError(result.message));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login({
    required String phone,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final result = await authRepo.login(
        phone: phone,
        password: password,
      );

      await LocalStorage.saveToken(result.token);
      tokenCubit.setLoggedIn();

      emit(AuthLoginSuccess(result.token));
    } catch (e) {
      final cleanMessage = e.toString().replaceFirst("Exception: ", "");
      emit(AuthError(
        cleanMessage.isEmpty ? "حدث خطأ غير متوقع" : cleanMessage,
      ));

      //emit(AuthError(e.toString()));
    }
  }
}
