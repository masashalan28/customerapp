import 'package:customerapp/%20features/market/presentation/view/markets_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import ' features/auth/presentation/manager/Register/auth_cubit.dart';
import ' features/auth/presentation/manager/ResetPassword/reset_password_cubit.dart';
import ' features/auth/presentation/manager/forget_password/forgetpassword_cubit.dart';
import ' features/auth/presentation/manager/logout/logout_cubit.dart';
import ' features/auth/presentation/manager/verifyphonecode/verify_phone_cubit.dart';
import ' features/auth/presentation/view/login_page.dart';
import ' features/market/presentation/manager/department_market_cubit.dart/market_details_cubit.dart';
import ' features/market/presentation/manager/markets/markets_cubit.dart';
import ' features/market/presentation/manager/products/products_cubit.dart';
import 'core/cubits/token_cubit/token_cubit.dart';
import 'core/utils/app_router.dart';
import 'core/utils/local_storage.dart';
import 'core/utils/servise_locator.dart';

void main() async {
  setup();
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorage.init();

  final tokenCubit = getIt<TokenCubit>();
  tokenCubit.checkLogin();

  runApp(MyApp(tokenCubit: tokenCubit));
}

class MyApp extends StatelessWidget {
  final TokenCubit tokenCubit;
  const MyApp({super.key, required this.tokenCubit});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: tokenCubit),
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        BlocProvider(create: (_) => getIt<VerifyPhoneCubit>()),
        BlocProvider(create: (_) => getIt<LogoutCubit>()),
        BlocProvider(create: (_) => getIt<TokenCubit>()),
        BlocProvider(create: (_) => getIt<ForgetPasswordCubit>()),
        BlocProvider(create: (_) => getIt<ResetPasswordCubit>()),
        BlocProvider(create: (_) => getIt<MarketsCubit>()),
        BlocProvider(create: (_) => getIt<MarketDetailsCubit>()),
        BlocProvider(
          create: (_) => getIt<ProductsCubit>(),
        ),
      ],
      child: BlocBuilder<TokenCubit, bool>(
        builder: (context, isLoggedIn) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: AppRouter.generateRoute,
            home: isLoggedIn ? const MarketsPage() : const LoginPage(),
          
          );
        },
      ),
    );
  }
}
