// import 'package:flutter/material.dart';

// import '../../../../../core/utils/app_style.dart';
// import '../../../../../core/widget/text_field.dart';

// class BodyResetPassword extends StatelessWidget {
//   final TextEditingController password;

//   final TextEditingController confirmPassword;

//   final FocusNode passwordFocus;
//   final FocusNode confirmPasswordFocus;

//   final VoidCallback onSubmit;

//   const BodyResetPassword({
//     super.key,
//     required this.password,
//     required this.confirmPassword,
//     required this.passwordFocus,
//     required this.confirmPasswordFocus,
//     required this.onSubmit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const Align(
//           alignment: Alignment.centerRight,
//           child: Text("كلمة السر الجديدة", style: AppTextStyles.subtitle),
//         ),
//         const SizedBox(height: 8),

//         /// 🔒 Password
//         CustomTextField(
//           controller: password,
//           focusNode: passwordFocus,
//           hint: "ادخل كلمة السر الجديدة",
//           prefixIcon: Icons.lock_outline,
//           isPassword: true,
//           textInputAction: TextInputAction.next,
//           onSubmitted: (_) {
//             FocusScope.of(context).requestFocus(confirmPasswordFocus);
//           },
//           validator: (v) {
//             if (v == null || v.isEmpty) return "أدخل كلمة السر";
//             if (v.length < 6) return "كلمة المرور ضعيفة";
//             return null;
//           },
//         ),

//         const SizedBox(height: 15),

//         const Align(
//           alignment: Alignment.centerRight,
//           child: Text("تأكيد كلمة السر", style: AppTextStyles.subtitle),
//         ),
//         const SizedBox(height: 8),

//         /// 🔒 Confirm Password
//         CustomTextField(
//           controller: confirmPassword,
//           focusNode: confirmPasswordFocus,
//           hint: "أعد كتابة كلمة السر",
//           prefixIcon: Icons.lock_outline,
//           isPassword: true,
//           textInputAction: TextInputAction.done,
//           onSubmitted: (_) => onSubmit(),

//           /// 🔥 أهم جزء
//           validator: (v) {
//             if (v == null || v.isEmpty) {
//               return "أعد إدخال كلمة المرور";
//             }
//             if (v != password.text) {
//               return "كلمتا المرور غير متطابقتين";
//             }
//             return null;
//           },
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widget/text_field.dart';

class BodyResetPassword extends StatefulWidget {
  final TextEditingController password;
  final TextEditingController confirmPassword;
  final FocusNode passwordFocus;
  final FocusNode confirmPasswordFocus;
  final VoidCallback onSubmit;
  final Function(bool isValid) onValidationChanged; // 🔥

  const BodyResetPassword({
    super.key,
    required this.password,
    required this.confirmPassword,
    required this.passwordFocus,
    required this.confirmPasswordFocus,
    required this.onSubmit,
    required this.onValidationChanged,
  });

  @override
  State<BodyResetPassword> createState() => _BodyResetPasswordState();
}

class _BodyResetPasswordState extends State<BodyResetPassword> {
  String? error;

  void validate() {
    final pass = widget.password.text;
    final confirm = widget.confirmPassword.text;

    if (confirm.isEmpty) {
      error = "تأكيد كلمة السر مطلوب";
    } else if (pass != confirm) {
      error = "كلمتا المرور غير متطابقتين";
    } else {
      error = null;
    }

    widget.onValidationChanged(error == null && confirm.isNotEmpty);

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    widget.password.addListener(validate);
    widget.confirmPassword.addListener(validate);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text("كلمة السر الجديدة", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),

        /// 🔒 Password
        CustomTextField(
          controller: widget.password,
          focusNode: widget.passwordFocus,
          hint: "ادخل كلمة السر الجديدة",
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            FocusScope.of(context)
                .requestFocus(widget.confirmPasswordFocus);
          },
        ),

        const SizedBox(height: 15),

        const Align(
          alignment: Alignment.centerRight,
          child: Text("تأكيد كلمة السر", style: AppTextStyles.subtitle),
        ),
        const SizedBox(height: 8),

        CustomTextField(
          controller: widget.confirmPassword,
          focusNode: widget.confirmPasswordFocus,
          hint: "أعد كتابة كلمة السر",
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => widget.onSubmit(),
          onChanged: (_) => validate(),

          errorText: error,

          suffix: error == null &&
                  widget.confirmPassword.text.isNotEmpty
              ? const Icon(Icons.check, color: Colors.green)
              : null,
        ),
      ],
    );
  }
}