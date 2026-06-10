import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/constants/colors.dart';

class ProductDetailsImage extends StatelessWidget {
  final String imageUrl;

  const ProductDetailsImage({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final fixedImage = imageUrl.replaceAll("\\", "/");

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 343 / 257.25,
        child: CachedNetworkImage(
          imageUrl: fixedImage,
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
            return Container(
              color: AppColors.backgroundgrey,
              child: const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 42,
                  color: AppColors.textSecondary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}