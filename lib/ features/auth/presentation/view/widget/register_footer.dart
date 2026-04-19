import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/utils/app_router.dart';

class RegisterFooter extends StatelessWidget {
  const RegisterFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(fontFamily: "Cairo"),
            children: [
              const TextSpan(
                text: "بالنقر على التالي، أنت توافق على ",
                style: AppTextStyles.caption,
              ),
              TextSpan(
                text: "الشروط والأحكام",
                style: AppTextStyles.subtitle.copyWith(fontSize: 12),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.termsAndConditionsPage,
                    );
                  },
              ),
              const TextSpan(
                text: " و ",
                style: AppTextStyles.caption,
              ),
              TextSpan(
                text: " سياسة الخصوصية ",
                style: AppTextStyles.subtitle.copyWith(fontSize: 12),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.termsAndConditionsPage,
                    );
                  },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.loginPage);
              },
              child: Text(
                "تسجيل الدخول",
                style: AppTextStyles.subtitle.copyWith(fontSize: 12),
              ),
            ),
            const Text(
              " لديك حساب بالفعل؟",
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ],
    );
  }
}
