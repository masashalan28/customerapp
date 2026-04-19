
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_style.dart';

class HeaderResetPassword extends StatelessWidget {
  const HeaderResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.topRight,
          child: CircleAvatar(
            backgroundColor: AppColors.backgroundgrey,
            child: Icon(
              Icons.arrow_forward,
              color: AppColors.textPrimary,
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
        const Text("  إعادة تعيين كلمة المرور", style: AppTextStyles.title),
        const SizedBox(height: 10),
        const Text(
          "الرجاء ادخال كلمة السر الجديدة وتأكيدها للمتابعة",
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }
}
