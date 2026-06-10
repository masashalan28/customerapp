import 'package:flutter/material.dart';

import '../constants/colors.dart';

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontFamily: "Cairo",
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 36 / 28,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );
  static const TextStyle subtitle = TextStyle(
    fontFamily: "Cairo",
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 20 / 16,
    color: AppColors.textPrimary,
  );
  static const TextStyle subtitle2 = TextStyle(
    fontFamily: "Cairo",
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 28 / 18,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle body = TextStyle(
    fontFamily: "Cairo",
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 20 / 18,
    letterSpacing: 0,
    color: AppColors.textSecondary,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: "Cairo",
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.textSecondary2,
  );
  
  static const TextStyle caption2 = TextStyle(
    fontFamily: "Cairo",
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.textSecondary2,
  );
  static const TextStyle button = TextStyle(
    fontFamily: "Cairo",
    fontSize: 16,
    fontWeight: FontWeight.w800,
    height: 24 / 16,
    letterSpacing: 0,
    color: AppColors.background,
  );
   static const TextStyle hint = TextStyle(
    fontFamily: "Cairo",
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.lastdarajeh,
  );
}
