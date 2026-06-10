import 'package:customerapp/%20features/auth/presentation/view/widget/privacy_Checkbox.dart';
import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class PrivacyBottom extends StatelessWidget {
  final bool isAccepted;
  final Function(bool) onChanged;
  final VoidCallback onContinue;

  const PrivacyBottom({
    super.key,
    required this.isAccepted,
    required this.onChanged,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrivacyCheckbox(value: isAccepted, onChanged: onChanged),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: isAccepted ? onContinue : null,
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith(
                  (states) => states.contains(MaterialState.disabled)
                      ? AppColors.secondry
                      : AppColors.primary,
                ),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                textDirection: TextDirection.rtl,
                children: [
                  Text("متابعة", style: AppTextStyles.button),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_back,
                    color: AppColors.background,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
