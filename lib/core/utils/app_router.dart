import 'package:customerapp/%20features/auth/presentation/view/RegisterView.dart';
import 'package:customerapp/%20features/auth/presentation/view/verify_code_view.dart';
import 'package:flutter/material.dart';
import '../../ features/auth/presentation/view/TermsAndConditionsPage.dart';
import '../../ features/auth/presentation/view/forget_password.dart';
import '../../ features/auth/presentation/view/login_page.dart';
import '../../ features/auth/presentation/view/resret_password.dart';
import 'verify_flow.dart';

class AppRouter {
  static const register = "/register";
  static const loginPage = "/login";
  static const verifyCodeView = "/verify-code";
  static const resetPassword = "/reset-password";
  static const forgetpassword = "/forget-password";
  static const termsAndConditionsPage = "/terms-and-conditions";

  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case register:
        return MaterialPageRoute(
          builder: (_) => const RegisterView(),
        );
      case loginPage:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );
      // case verifyCodeView:
      //   return MaterialPageRoute(
      //     builder: (_) => const Verifycodeview(),
      //   );
          case verifyCodeView:
        final flow = settings.arguments as VerifyFlow;

        return MaterialPageRoute(
          builder: (_) => Verifycodeview(flow: flow),
        );

      case termsAndConditionsPage:
        return MaterialPageRoute(
          builder: (_) => const TermsAndConditionsPage(),
        );
      case forgetpassword:
        return MaterialPageRoute(
          builder: (_) => ForgetPassword(),
        );
      case resetPassword:
        return MaterialPageRoute(
          builder: (_) => ResetPassword(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("No Route Found")),
          ),
        );
    }
  }
}
