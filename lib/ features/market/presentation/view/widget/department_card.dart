import 'package:cached_network_image/cached_network_image.dart';
import 'package:customerapp/core/constants/colors.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../data/model/market_category_model.dart';

class CategoryCard extends StatefulWidget {
  final MarketCategoryModel category;
  final bool marketIsOpen;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.marketIsOpen,
    required this.onTap,
  });

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    final disabled = !widget.marketIsOpen;

    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: disabled ? null : (_) => setState(() => scale = 0.97),
        onTapCancel: disabled ? null : () => setState(() => scale = 1),
        onTapUp: disabled ? null : (_) => setState(() => scale = 1),
        onTap: disabled ? null : widget.onTap,
        child: Opacity(
          opacity: disabled ? 0.55 : 1,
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
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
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
                          imageUrl: widget.category.image,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(milliseconds: 250),
                          placeholder: (context, url) {
                            return Container(
                              color: AppColors.backgroundgrey,
                              child: const Center(
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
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
                        //   widget.category.image,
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
                        // if (disabled)
                        //   Container(
                        //     color: AppColors.background.withOpacity(0.6),
                        //   ),
                      ],
                    ),
                  ),
                  Container(
                    height: 42,
                    width: double.infinity,
                    alignment: Alignment.center,
                    color: AppColors.background,
                    child: Text(
                      widget.category.name,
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
      ),
    );
  }
}
