import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_style.dart';
import '../../../data/model/product_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
class ProductCard extends StatefulWidget {
  final ProductModel product;
final VoidCallback onTap;
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => scale = 0.97);
        },
        onTapCancel: () {
          setState(() => scale = 1);
        },
        onTapUp: (_) {
          setState(() => scale = 1);
        },
      onTap: widget.onTap,
      //  onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.strock,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                   child:CachedNetworkImage(
  imageUrl: widget.product.image,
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
                  //   widget.product.image.replaceAll("\\", "/"),
                  //   width: double.infinity,
                  //   fit: BoxFit.cover,
                  //   errorBuilder: (_, __, ___) {
                  //     return Container(
                  //       color: AppColors.backgroundgrey,
                  //       child: const Center(
                  //         child: Icon(Icons.image),
                  //       ),
                  //     );
                  //   },
                  // ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    14,
                    10,
                    14,
                    12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        widget.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.subtitle,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption,
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ل.س /${widget.product.unit}",
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primary,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            " ${widget.product.price}",
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
