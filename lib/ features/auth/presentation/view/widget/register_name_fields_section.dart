import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widget/text_field.dart';

class NameFieldsSection extends StatelessWidget {
  final TextEditingController firstName;
  final TextEditingController lastName;

  final FocusNode firstFocus;
  final FocusNode lastFocus;
  final FocusNode nextFocus;

  const NameFieldsSection({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.firstFocus,
    required this.lastFocus,
    required this.nextFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text("الاسم الاول", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),
        CustomTextField(
          controller: firstName,
          focusNode: firstFocus,
          hint: "أدخل اسمك الأول",
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(lastFocus);
          },
          validator: (v) =>
              v == null || v.isEmpty ? "أدخل الاسم الأول" : null,
        ),

        const SizedBox(height: 15),

        const Align(
          alignment: Alignment.centerRight,
          child: Text("الاسم الاخير", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),
        CustomTextField(
          controller: lastName,
          focusNode: lastFocus,
          hint: "أدخل اسمك الأخير",
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            FocusScope.of(context).requestFocus(nextFocus);
          },
          validator: (v) =>
              v == null || v.isEmpty ? "أدخل الاسم الأخير" : null,
        ),
      ],
    );
  }
}