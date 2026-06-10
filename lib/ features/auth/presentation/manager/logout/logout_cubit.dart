import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/local_storage.dart';
import '../../../../../core/cubits/token_cubit/token_cubit.dart';
import '../../../data/repo/auth_repo.dart';
import 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final AuthRepo authRepo;
  final TokenCubit tokenCubit;

  LogoutCubit(this.authRepo, this.tokenCubit) : super(LogoutInitial());

  Future<void> logout() async {
    emit(LogoutLoading());

    try {
      await authRepo.logout();
      await LocalStorage.clear();
       tokenCubit.setLoggedOut();

      emit(LogoutSuccess("تم تسجيل الخروج بنجاح"));
    } catch (e) {
      emit(LogoutFailure("تعذر تسجيل الخروج، حاول مرة أخرى"));
    }
  }
}
