
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_router.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widget/text_field.dart';

class PasswordSection extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmit;

  const PasswordSection({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.forgetpassword);
              },
              child: const Text(
                "نسيت كلمة المرور؟",
                style: AppTextStyles.subtitle,
              ),
            ),
           const  Text("كلمة المرور", style: AppTextStyles.subtitle),
          ],
        ),
        const SizedBox(height: 8),
        CustomTextField(
          controller: controller,
          focusNode: focusNode,
          hint: "********",
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => onSubmit(),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "أدخل كلمة المرور";
            }
            if (value.length < 6) {
              return "كلمة المرور ضعيفة";
            }
            return null;
          },
        ),
      ],
    );
  }
}
