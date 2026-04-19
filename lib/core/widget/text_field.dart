import 'package:flutter/material.dart';
import '../constants/colors.dart';

// class CustomTextField extends StatefulWidget {
//   final String hint;
//   final IconData? prefixIcon;
//   final IconData? suffixIcon;
//   final bool isPassword;
//   final TextEditingController? controller;
//   final String? Function(String?)? validator;
//   final TextInputType keyboardType;

//   const CustomTextField({
//     super.key,
//     required this.hint,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.isPassword = false,
//     this.controller,
//     this.validator,
//     this.keyboardType = TextInputType.text,
//   });

//   @override
//   State<CustomTextField> createState() => _CustomTextFieldState();
// }

// class _CustomTextFieldState extends State<CustomTextField> {
//   bool obscure = true;

//   @override
//   void initState() {
//     super.initState();
//     obscure = widget.isPassword;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 56,
//       decoration: BoxDecoration(
//         color: const Color(0xFFF9FAFB),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Row(
//         textDirection: TextDirection.rtl,
//         children: [
//           const SizedBox(width: 8),

//           /// 🔹 Prefix Icon
//           if (widget.prefixIcon != null)
//             Icon(widget.prefixIcon, color: AppColors.lastdarajeh),

//           const SizedBox(width: 8),

//           /// 🔹 TextField
//           Expanded(
//             child: TextFormField(
//               controller: widget.controller,
//               validator: widget.validator,
//               keyboardType: widget.keyboardType,
//               obscureText: obscure,
//               textAlign: TextAlign.right,
//               decoration: InputDecoration(
//                 hintText: widget.hint,
//                 hintStyle: const TextStyle(
//                   fontFamily: "Cairo",
//                   fontWeight: FontWeight.w400,
//                   fontSize: 14,
//                   color: AppColors.lastdarajeh,
//                 ),
//                 border: InputBorder.none,
//               ),
//             ),
//           ),

//           /// 🔹 Suffix Icon / Password Toggle
//           if (widget.isPassword)
//             GestureDetector(
//               onTap: () {
//                 setState(() {
//                   obscure = !obscure;
//                 });
//               },
//               child: Icon(
//                 obscure ? Icons.visibility_off : Icons.visibility,
//                 color: AppColors.lastdarajeh,
//               ),
//             )
//           else if (widget.suffixIcon != null)
//             Icon(widget.suffixIcon, color: AppColors.lastdarajeh),

//           const SizedBox(width: 10),
//         ],
//       ),
//     );
//   }
// }

class CustomTextField extends StatefulWidget {
  final String hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  final FocusNode? focusNode;
  final Function(String)? onSubmitted;
  final TextInputAction? textInputAction;

  const CustomTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,

    /// ✅ الجديد
    this.focusNode,
    this.onSubmitted,
    this.textInputAction,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obscure = true;

  @override
  void initState() {
    super.initState();
    obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          const SizedBox(width: 8),

          /// 🔹 Prefix Icon
          if (widget.prefixIcon != null)
            Icon(widget.prefixIcon, color: AppColors.lastdarajeh),

          const SizedBox(width: 8),

          /// 🔹 TextField
          Expanded(
            child: TextFormField(
              controller: widget.controller,
              focusNode: widget.focusNode, // ✅
              validator: widget.validator,
              keyboardType: widget.keyboardType,
              obscureText: obscure,
              textAlign: TextAlign.right,
              textInputAction: widget.textInputAction, // ✅
              onFieldSubmitted: widget.onSubmitted, // ✅
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: AppColors.lastdarajeh,
                ),
                border: InputBorder.none,
              ),
            ),
          ),

          /// 🔹 Suffix Icon / Password Toggle
          if (widget.isPassword)
            GestureDetector(
              onTap: () {
                setState(() {
                  obscure = !obscure;
                });
              },
              child: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: AppColors.lastdarajeh,
              ),
            )
          else if (widget.suffixIcon != null)
            Icon(widget.suffixIcon, color: AppColors.lastdarajeh),

          const SizedBox(width: 10),
        ],
      ),
    );
  }
}