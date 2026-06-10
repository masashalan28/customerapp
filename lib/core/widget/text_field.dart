// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../constants/colors.dart';

// class CustomTextField extends StatefulWidget {
//   final String hint;
//   final IconData? prefixIcon;
//   final IconData? suffixIcon;
//   final bool isPassword;
//   final TextEditingController? controller;
//   final String? Function(String?)? validator;
//   final TextInputType keyboardType;
//   final FocusNode? focusNode;
//   final Function(String)? onSubmitted;
//   final TextInputAction? textInputAction;
//   final String? prefixText;
//   final List<TextInputFormatter>? inputFormatters;
//   const CustomTextField({
//     super.key,
//     required this.hint,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.isPassword = false,
//     this.controller,
//     this.validator,
//     this.keyboardType = TextInputType.text,
//     this.prefixText,
//     this.inputFormatters,

//     /// ✅ الجديد
//     this.focusNode,
//     this.onSubmitted,
//     this.textInputAction,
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
//               focusNode: widget.focusNode, // ✅
//               validator: widget.validator,
//               keyboardType: widget.keyboardType,
//               obscureText: obscure,
//               textAlign: TextAlign.right,
//               textInputAction: widget.textInputAction, // ✅
//               onFieldSubmitted: widget.onSubmitted, // ✅
//               inputFormatters: widget.inputFormatters,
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

//           if (widget.prefixText != null) ...[
//             Text(
//               widget.prefixText!,
//               style: const TextStyle(
//                 fontFamily: "Cairo",
//                 fontSize: 16,
//                 color: AppColors.blackcolor,
//               ),
//             ),
//             const SizedBox(width: 6),
//           ],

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
import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';

class CustomTextField extends StatefulWidget {
  final String hint;
  final IconData? prefixIcon;
  final Widget? suffix;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final Function(String)? onSubmitted;
  final TextInputAction? textInputAction;
  final String? prefixText;
  final List<TextInputFormatter>? inputFormatters;
  final String? errorText;
  final Function(String)? onChanged;

  const CustomTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.suffix,
    this.isPassword = false,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.prefixText,
    this.inputFormatters,
    this.focusNode,
    this.onSubmitted,
    this.textInputAction,
    this.errorText,
    this.onChanged,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.backgroundgrey,
        
            borderRadius: BorderRadius.circular(16),
    
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              const SizedBox(width: 8),

              if (widget.prefixIcon != null)
                Icon(widget.prefixIcon, color: AppColors.lastdarajeh),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  focusNode: widget.focusNode,
                  validator: widget.validator,
                  keyboardType: widget.keyboardType,
                  obscureText: obscure,
                  textAlign: TextAlign.right,
                  textInputAction: widget.textInputAction,
                  onFieldSubmitted: widget.onSubmitted,
                  inputFormatters: widget.inputFormatters,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: widget.onChanged,
                  decoration: InputDecoration(
                    hintText: widget.hint,
                    hintStyle: AppTextStyles.hint,
                    border: InputBorder.none,
                    errorStyle: const TextStyle(
                      fontFamily: "Cairo",
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              if (widget.prefixText != null) ...[
                Text(
                  widget.prefixText!,
                  style: const TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 16,
                    color: AppColors.blackcolor,
                  ),
                ),
                const SizedBox(width: 6),
              ],

              ///  suffix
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
              else if (widget.suffix != null)
                widget.suffix!,

              const SizedBox(width: 10),
            ],
          ),
        ),
        if (widget.errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 5, right: 10),
            child: Text(
              widget.errorText!,
              style: AppTextStyles.caption.copyWith(color: AppColors.redcolor),
            ),
          ),
      ],
    );
  }
}
