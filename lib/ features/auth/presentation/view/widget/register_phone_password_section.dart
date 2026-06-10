import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widget/text_field.dart';

class PhonePasswordSection extends StatelessWidget {
  final TextEditingController phone;
  final TextEditingController password;

  final FocusNode phoneFocus;
  final FocusNode passwordFocus;

  final VoidCallback onSubmit;

  const PhonePasswordSection({
    super.key,
    required this.phone,
    required this.password,
    required this.phoneFocus,
    required this.passwordFocus,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text("رقم الهاتف", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),
        CustomTextField(
          controller: phone,
          focusNode: phoneFocus,
          hint: "9X XXX XXXX",
          prefixText: "+963",
          prefixIcon: Icons.phone_android_rounded,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(passwordFocus);
          },
          validator: (v) {
            if (v == null || v.isEmpty) return "أدخل رقم الهاتف";
            if (v.length < 9) return "رقم غير صحيح";
            return null;
          },
        ),
        const SizedBox(height: 15),
        const Align(
          alignment: Alignment.centerRight,
          child: Text("كلمة المرور", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),
        CustomTextField(
          controller: password,
          focusNode: passwordFocus,
          hint: "********",
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => onSubmit(),
          validator: (v) {
            if (v == null || v.isEmpty) return "أدخل كلمة المرور";
            if (v.length < 6) return "كلمة المرور ضعيفة";
            return null;
          },
        ),
      ],
    );
  }
}
