import 'package:customerapp/%20features/auth/presentation/view/privacy_policy_page.dart';
import 'package:customerapp/%20features/auth/presentation/view/register_view.dart';
import 'package:customerapp/%20features/auth/presentation/view/verify_code_view.dart';
import 'package:customerapp/%20features/market/presentation/view/market_department.dart';
import 'package:customerapp/%20features/market/presentation/view/markets_page.dart';
import 'package:customerapp/%20features/market/presentation/view/products_page.dart';
import 'package:flutter/material.dart';
import '../../ features/auth/presentation/view/terms_and_conditions_page.dart';
import '../../ features/auth/presentation/view/forget_password.dart';
import '../../ features/auth/presentation/view/login_page.dart';
import '../../ features/auth/presentation/view/resret_password.dart';
import '../../ features/market/data/model/market_model.dart';
import '../../ features/market/presentation/view/subcategory_page.dart';
import '../../ features/profile/presentation/view/profile_page.dart';
import 'verify_flow.dart';

class AppRouter {
  static const register = "/register";
  static const loginPage = "/login";
  static const verifyCodeView = "/verify-code";
  static const resetPassword = "/reset-password";
  static const forgetpassword = "/forget-password";
  static const termsAndConditionsPage = "/terms-and-conditions";
  static const profile = "/profile";
  static const privacyPolicyPage = "/privacy_policy_page";
  static const marketPage = "/market_page";
  static const marketdepartment = "/market_department";
  static const subCategoryPage = "/subCategoryPage";
  static const productsPage = "/products_page";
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
      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfilePage(),
        );

      case verifyCodeView:
        final args = settings.arguments as Map?;
        final flow = args?["flow"] as VerifyFlow? ?? VerifyFlow.register;
        final phone = args?["phone"]?.toString() ?? "";
        return MaterialPageRoute(
          builder: (_) => Verifycodeview(
            flow: flow,
            phone: phone,
          ),
        );

      case termsAndConditionsPage:
        return MaterialPageRoute(
          builder: (_) => const TermsAndConditionsPage(),
        );
      case forgetpassword:
        return MaterialPageRoute(
          builder: (_) => const ForgetPassword(),
        );
      case resetPassword:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ResetPassword(
            token: args["token"],
          ),
        );
      case privacyPolicyPage:
        return MaterialPageRoute(
          builder: (_) => const PrivacyPolicyView(),
        );
      case marketPage:
        return MaterialPageRoute(
          builder: (_) => const MarketsPage(),
        );
      case marketdepartment:
        final market = settings.arguments as MarketModel;

        return MaterialPageRoute(
          builder: (_) => MarketDetailsPage(
            market: market,
            marketId: market.id,
          ),
        );
      case subCategoryPage:
        final args = settings.arguments as Map<String, dynamic>;

        return MaterialPageRoute(
          builder: (_) => SubCategoryPage(
            title: args["title"],
            marketId: args["marketId"],
            subCategories: args["subCategories"],
          ),
        );
  case productsPage:
  final args =
      settings.arguments
          as Map<String, dynamic>;

  return MaterialPageRoute(
    builder: (_) => ProductsPage(
      title: args["title"],
      marketId: args["marketId"],
      subcategoryId:
          args["subcategoryId"],
    ),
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
