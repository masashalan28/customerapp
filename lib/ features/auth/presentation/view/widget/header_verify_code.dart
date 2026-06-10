import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_router.dart';
import '../../../../../core/utils/app_style.dart';

class HeaderVerifyCode extends StatelessWidget {
  const HeaderVerifyCode({super.key});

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
                    AppRouter.forgetpassword,
                    (route) => false,
                  );
                },
              )),
        ),
        const SizedBox(height: 40),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.backgroundgrey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.phone_iphone,
              size: 40, color: AppColors.primary),
        ),
        const SizedBox(height: 20),
        const Text("أدخل رمز التحقق", style: AppTextStyles.subtitle2),
        const SizedBox(height: 10),
        const Text(
          "أرسلنا رمز تحقق مكون من 5 أرقام إلى رقم هاتفك",
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }
}
