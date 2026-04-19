import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../utils/app_style.dart';
class CustomButton extends StatelessWidget {
  final String text;
  final IconData? icon; // ✅ صار اختياري
  final VoidCallback? onPressed;

  const CustomButton({
    super.key,
    required this.text,
    this.icon, // ✅ مو required
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textDirection: TextDirection.rtl,
          children: [
            Text(text, style: AppTextStyles.button),
            if (icon != null) ...[
              const SizedBox(width: 6),
              Icon(
                icon,
                color: AppColors.background,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
