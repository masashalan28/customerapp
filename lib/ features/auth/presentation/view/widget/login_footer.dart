import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/utils/app_router.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.rtl,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "ليس لديك حساب؟ ",
          style: AppTextStyles.caption,
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.register);
          },
          child: Text(
            "إنشاء حساب جديد",
            style: AppTextStyles.subtitle.copyWith(fontSize: 12),
          ),
        ),
      ],
    );
  }
}