import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_router.dart';
import '../../../../../core/utils/app_style.dart';

class RegisterHeaderSection extends StatelessWidget {
  const RegisterHeaderSection({super.key});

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
              )),
        ),
        const SizedBox(height: 15),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.person_add,
            color: AppColors.background,
            size: 40,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "إنشاء حساب جديد",
          style: AppTextStyles.title,
        ),
      ],
    );
  }
}
