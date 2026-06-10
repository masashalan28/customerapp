// import 'package:flutter/material.dart';

// import '../../../../../core/constants/colors.dart';

// class OtpBox extends StatefulWidget {
//   final TextEditingController controller;
//   final FocusNode focusNode;
//   final FocusNode? nextFocus;
//   final Function(String)? onChanged;
//   const OtpBox({
//     super.key,
//     required this.controller,
//     required this.focusNode,
//     this.nextFocus,
//      this.onChanged
//   });

//   @override
//   State<OtpBox> createState() => _OtpBoxState();
// }

// class _OtpBoxState extends State<OtpBox> {
//   bool isFocused = false;

//   @override
//   void initState() {
//     super.initState();

//     widget.focusNode.addListener(() {
//       setState(() {
//         isFocused = widget.focusNode.hasFocus;
//       });
//     });

//     widget.controller.addListener(() {
//       setState(() {});
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       width: 55,
//       height: 60,
//       decoration: BoxDecoration(
//         color: AppColors.background,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: isFocused ? AppColors.textPrimary : AppColors.lastdarajeh,
//           width: isFocused ? 2 : 1.5,
//         ),
//         boxShadow: isFocused
//             ? [
//                 BoxShadow(
//                   color: AppColors.primary.withOpacity(0.2),
//                   blurRadius: 10,
//                 ),
//               ]
//             : [],
//       ),
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           if (widget.controller.text.isEmpty)
//             Container(
//               width: 18,
//               height: 3,
//               decoration: BoxDecoration(
//                 color: AppColors.lastdarajeh,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),

//           TextField(
//             controller: widget.controller,
//             focusNode: widget.focusNode,
//             keyboardType: TextInputType.number,
//             textAlign: TextAlign.center,
//             maxLength: 1,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//             decoration: const InputDecoration(
//               counterText: "",
//               border: InputBorder.none,
//             ),
//             onChanged: (value) {
//               if (value.isNotEmpty && widget.nextFocus != null) {
//                 FocusScope.of(context).requestFocus(widget.nextFocus);
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';

class OtpBox extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? nextFocus;

  final Function(String)? onChanged;

  const OtpBox(
      {super.key,
      required this.controller,
      required this.focusNode,
      this.nextFocus,
      this.onChanged});

  @override
  State<OtpBox> createState() => _OtpBoxState();
}

class _OtpBoxState extends State<OtpBox> {
  bool isFocused = false;

  @override
  void initState() {
    super.initState();

    widget.focusNode.addListener(() {
      setState(() {
        isFocused = widget.focusNode.hasFocus;
      });
    });

    widget.controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 55,
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused ? AppColors.textPrimary : AppColors.lastdarajeh,
          width: isFocused ? 2 : 1.5,
        ),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 10,
                ),
              ]
            : [],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (widget.controller.text.isEmpty)
            Container(
              width: 18,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.lastdarajeh,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          TextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            decoration: const InputDecoration(
              counterText: "",
              border: InputBorder.none,
            ),
            onChanged: (value) {
              if (value.isNotEmpty && widget.nextFocus != null) {
                FocusScope.of(context).requestFocus(widget.nextFocus);
              }
              widget.onChanged?.call(value);
            },
          ),
        ],
      ),
    );
  }
}
