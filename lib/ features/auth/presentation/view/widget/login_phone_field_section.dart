import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widget/text_field.dart';

class PhoneFieldSection extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocus;

  const PhoneFieldSection({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.nextFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "رقم الهاتف",
            style: AppTextStyles.subtitle,
          ),
        ),
        const SizedBox(height: 5),
        CustomTextField(
          controller: controller,
          focusNode: focusNode,
          hint: "9X XXX XXXX",
          prefixText: "+963",
          prefixIcon: Icons.phone_android_rounded,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(nextFocus);
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "أدخل رقم الهاتف";
            }
            return null;
          },
        ),
      ],
    );
  }
}
