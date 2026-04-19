import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

// class TermsCheckbox extends StatefulWidget {
//   const TermsCheckbox({super.key});

//   @override
//   State<TermsCheckbox> createState() => _TermsCheckboxState();
// }

// class _TermsCheckboxState extends State<TermsCheckbox> {
//   bool isChecked = false;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       textDirection: TextDirection.rtl,
//       children: [
//         Checkbox(
//           value: isChecked,
//           activeColor: AppColors.primary,
//           onChanged: (value) {
//             setState(() {
//               isChecked = value!;
//             });
//           },
//         ),
//         const Expanded(
//           child: Text(
//             "لقد قرأت وأوافق على جميع الشروط والأحكام المذكورة أعلاه",
//             textAlign: TextAlign.right,
//             style: TextStyle(
//               fontFamily: "Cairo",
//               fontSize: 12,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

class TermsCheckbox extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;

  const TermsCheckbox({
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
            text: const TextSpan(
              style: TextStyle(
                fontFamily: "Cairo",
                fontSize: 14,
              ),
              children: [
                TextSpan(
                  text: "لقد قرأت وأوافق على جميع ",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 20 / 14,
                    letterSpacing: 0,
                    color: AppColors.textSecondary,
                  ),
                ),
                TextSpan(
                  text: "الشروط والأحكام",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 20 / 14,
                    letterSpacing: 0,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextSpan(
                  text: " المذكورة أعلاه ",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 20 / 14,
                    letterSpacing: 0,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
