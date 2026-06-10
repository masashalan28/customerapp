// import 'package:flutter/material.dart';

// import '../../../../../core/constants/colors.dart';

// class ProductsHeader extends StatelessWidget {
//   final String title;

//   const ProductsHeader({
//     super.key,
//     required this.title,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 42,

//       child: Stack(
//         alignment: Alignment.center,

//         children: [
//           Center(
//             child: Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.w800,
//                 color: Color(0xff163A63),
//               ),
//             ),
//           ),

//           Align(
//             alignment: Alignment.centerRight,
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pop(context);
//               },

//               child: Container(
//                 width: 42,
//                 height: 42,

//                 decoration:
//                     const BoxDecoration(
//                   color:
//                       AppColors.backgroundgrey,
//                   shape: BoxShape.circle,
//                 ),

//                 child: const Icon(
//                   Icons.arrow_forward,
//                   size: 20,
//                   color:
//                       AppColors.textPrimary,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// products_header.dart

import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_style.dart';

class ProductsHeader extends StatelessWidget {
  final String title;

  const ProductsHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Text(
              title,
              style: AppTextStyles.subtitle2.copyWith(
                fontSize: 28,
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: AppColors.backgroundgrey,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
