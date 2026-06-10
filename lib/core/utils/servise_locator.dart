import 'package:customerapp/%20features/auth/data/repo/auth_repo.dart';
import 'package:customerapp/%20features/auth/presentation/manager/logout/logout_cubit.dart';
import 'package:customerapp/%20features/market/presentation/manager/products/products_cubit.dart';
import 'package:customerapp/core/network/api_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../ features/auth/data/repo/auth_repo_impl.dart';
import '../../ features/auth/presentation/manager/Register/auth_cubit.dart';
import '../../ features/auth/presentation/manager/ResetPassword/reset_password_cubit.dart';
import '../../ features/auth/presentation/manager/forget_password/forgetpassword_cubit.dart';
import '../../ features/auth/presentation/manager/verifyphonecode/verify_phone_cubit.dart';
import '../../ features/market/data/repo/market_repo.dart';
import '../../ features/market/data/repo/market_repo_impl.dart';
import '../../ features/market/presentation/manager/department_market_cubit.dart/market_details_cubit.dart';

import '../../ features/market/presentation/manager/markets/markets_cubit.dart';
import '../cubits/token_cubit/token_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  // Dio
  getIt.registerLazySingleton<Dio>(() {
    return Dio(BaseOptions(
       baseUrl: "http://10.0.2.2:8000",

     // baseUrl: "http://127.0.0.1:8000",

      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
  });

  // Api Service
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<Dio>()),
  );

  // Repo
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt<ApiService>()),
  );

  // Cubit
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepo>(), getIt<TokenCubit>()),
  );

  getIt.registerFactory<VerifyPhoneCubit>(
    () => VerifyPhoneCubit(getIt<AuthRepo>()),
  );
  getIt.registerFactory<LogoutCubit>(
    () => LogoutCubit(getIt<AuthRepo>(), getIt<TokenCubit>()),
  );

  getIt.registerFactory<TokenCubit>(
    () => TokenCubit(),
  );
  getIt.registerFactory<ForgetPasswordCubit>(
    () => ForgetPasswordCubit(getIt<AuthRepo>()),
  );

  getIt.registerFactory<ResetPasswordCubit>(
    () => ResetPasswordCubit(getIt<AuthRepo>()),
  );

  getIt.registerLazySingleton<MarketRepo>(
    () => MarketRepoImpl(getIt<ApiService>()),
  );
  getIt.registerFactory<MarketsCubit>(
    () => MarketsCubit(getIt<MarketRepo>()),
  );

  getIt.registerFactory<MarketDetailsCubit>(
    () => MarketDetailsCubit(getIt<MarketRepo>()),
  );
  getIt.registerFactory<ProductsCubit>(
    () => ProductsCubit(
      getIt<MarketRepo>(),
    ),
  );
}
