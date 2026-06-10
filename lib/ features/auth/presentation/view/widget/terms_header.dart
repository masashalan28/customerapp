import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_router.dart';

class TermsHeader extends StatelessWidget {
  const TermsHeader({super.key});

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
          child: Text("الشروط والأحكام", style: AppTextStyles.subtitle2),
        ),
      ],
    );
  }
}
