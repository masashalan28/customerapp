import 'dart:ui';
import 'package:customerapp/core/constants/colors.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          textDirection: TextDirection.rtl,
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
                    onPressed: () {},
                  )),
            ),
            const Spacer(),
            const SizedBox(
              width: 24,
            ),
            const Text(
              "حسابي",
              style: AppTextStyles.subtitle2,
            ),
            const Spacer(),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 28),
        ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 12,
              sigmaY: 12,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    "أحمد محمد",
                    style: AppTextStyles.subtitle2,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "+966 50 123 4567",
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 24),
                  Divider(
                    color: Colors.grey.shade300,
                    thickness: 1,
                    height: 1,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
