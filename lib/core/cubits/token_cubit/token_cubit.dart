
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utils/local_storage.dart';

class TokenCubit extends Cubit<bool> {
  TokenCubit() : super(false);

  void checkLogin() {
    final token = LocalStorage.getToken();
    if (token != null && token.isNotEmpty) {
    emit(true);
  } else {
    emit(false);
  }
}
  void setLoggedIn() {
    emit(true);
  }

void setLoggedOut() {
 // print("LOGGED OUT");
  emit(false);
}
}