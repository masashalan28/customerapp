import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class TermsHeader extends StatelessWidget {
  const TermsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: CircleAvatar(
            backgroundColor: AppColors.backgroundgrey,
            child: Icon(Icons.arrow_forward, color: AppColors.textPrimary),
          ),
        ),
        SizedBox(height: 10),
        Center(
          child: Text(
            "الشروط والأحكام",
            style: TextStyle(
              fontFamily: "Cairo",
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}