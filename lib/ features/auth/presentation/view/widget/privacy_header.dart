import 'package:customerapp/core/utils/app_style.dart';
import 'package:customerapp/core/utils/assets.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_router.dart';

class HeaderPrivacy extends StatelessWidget {
  const HeaderPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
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
                    AppRouter.register,
                    (route) => false,
                  );
                },
              )),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(" سياسة الخصوصية ", style: AppTextStyles.subtitle2),
        ),
        const SizedBox(height: 20),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.backgroundgrey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(AssetsData.privactimage),
          ),
        ),
        const SizedBox(height: 20),
        const Text(" سياسة الخصوصية ", style: AppTextStyles.subtitle2),
        const SizedBox(height: 10),
        Text(
            "نحن نولي أهمية كبرى لخصوصية بياناتك. توضح هذه السياسة أنواع البيانات التي نجمعها وكيفية استخدامها لضمان تقديم أفضل خدمة توصيل لك",
            textAlign: TextAlign.right,
            style:
                AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
