import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class PrivacyCheckbox extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;

  const PrivacyCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.rtl,
      children: [
        Checkbox(
          value: value,
          activeColor: AppColors.primary,
          onChanged: (val) => onChanged(val!),
        ),
        Expanded(
          child: RichText(
            textAlign: TextAlign.end,
            text: TextSpan(
              children: [
                const TextSpan(
                  text: "لقد قرأت وأوافق على جميع ",
                  style: AppTextStyles.caption,
                ),
                TextSpan(
                    text: " سياسة الخصوصية ",
                    style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
                const TextSpan(
                  text: " المذكورة أعلاه ",
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
