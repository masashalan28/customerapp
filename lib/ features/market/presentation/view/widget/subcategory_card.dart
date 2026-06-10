import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_style.dart';

class SubCategoryCard extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onTap;

  const SubCategoryCard({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: 1,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.strock,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                offset: const Offset(0, 4),
                color: Colors.black.withOpacity(0.05),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedNetworkImage(
  imageUrl: image,
  width: double.infinity,
  fit: BoxFit.cover,
  fadeInDuration: const Duration(milliseconds: 250),
  placeholder: (context, url) {
    return Container(
      color: AppColors.backgroundgrey,
      child: const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  },
  errorWidget: (context, url, error) {
    debugPrint("IMAGE ERROR => $url");
    debugPrint("ERROR => $error");

    return Container(
      color: AppColors.backgroundgrey,
      child: const Center(
        child: Icon(Icons.image_not_supported),
      ),
    );
  },
)
                      // Image.network(
                      //   image,
                      //   fit: BoxFit.cover,
                      //   errorBuilder: (_, __, ___) {
                      //     return Container(
                      //       color: const Color(0xffE9D8FF),
                      //       child: const Icon(
                      //         Icons.image,
                      //         size: 46,
                      //         color: Color(0xff4F27FF),
                      //       ),
                      //     );
                      //   },
                      // ),
                    ],
                  ),
                ),
                Container(
                  height: 42,
                  width: double.infinity,
                  alignment: Alignment.center,
                  color: AppColors.background,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subtitle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


//           child: Column(
//             children: [
//               Expanded(
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.vertical(
//                     top: Radius.circular(18),
//                   ),
//                   child: Image.network(
//                     image,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) {
//                       return Container(
//                         color: const Color(0xffE9D8FF),
//                         child: const Icon(
//                           Icons.image,
//                           //  size: 46,
//                           color: Color(0xff4F27FF),
//                         ),
//                       );
//                     },
//                   ),
//                   //  Image.network(
//                   //   image,
//                   //   width: double.infinity,
//                   //   fit: BoxFit.cover,
//                   // ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 8,
//                   vertical: 10,
//                 ),
//                 child: Text(
//                   title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   textAlign: TextAlign.center,
//                   style: AppTextStyles.subtitle.copyWith(
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
