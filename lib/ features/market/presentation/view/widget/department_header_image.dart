import 'package:customerapp/core/constants/colors.dart';
import 'package:flutter/material.dart';

class MarketDetailsHeaderImage extends StatelessWidget {
  final String imageUrl;

  const MarketDetailsHeaderImage({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(0),
          child: Image.network(
            imageUrl,
            height: 174,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                height: 174,
                width: double.infinity,
                color: AppColors.background,
                child: const Icon(Icons.image, size: 42),
              );
            },
          ),
        ),
        Positioned(
          top: 18,
          right: 18,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: AppColors.backgroundgrey,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back,
                  size: 20, color: AppColors.textPrimary),
            ),
          ),
        ),
      ],
    );
  }
}
