import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_router.dart';
import '../../../../../core/utils/app_style.dart';

class HeaderForgetPassword extends StatelessWidget {
  const HeaderForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topRight,
          child: CircleAvatar(
            backgroundColor: AppColors.backgroundgrey,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_forward,
                color: AppColors.textPrimary,
              ),
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.loginPage,
                  (route) => false,
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 40),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.phone_iphone,
              size: 40, color: AppColors.background),
        ),
        const SizedBox(height: 20),
        const Text("  نسيت كلمة المرور", style: AppTextStyles.title),
        const SizedBox(height: 10),
        const Text(
          "أدخل رقم هاتفك المرتبط بحسابك وسنرسل لك رمز\n "
          "رمز تحقق لإعادة تعيين كلمة المرور",
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }
}
