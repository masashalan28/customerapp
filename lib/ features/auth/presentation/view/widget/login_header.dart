
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_style.dart';

class HeaderLogin extends StatelessWidget {
  const HeaderLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,

          decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.blackcolor,
              )),
          child: Center(
            child: Image.asset(
              "assets/images/SVG.png",
              width: 40,
              height: 40,
              color: Colors.white,
            ),
          ),
          //child: const Icon(Icons.no_food, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 20),
        const Text(
          "مرحباً بك مجدداً",
          style: AppTextStyles.title,
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "سجل دخولك لمتابعة طلباتك من المطاعم والسوبر ماركت المفضلة لديك",
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ),
      ],
    );
  }
}
