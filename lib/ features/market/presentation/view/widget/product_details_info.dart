import 'package:flutter/material.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/utils/app_style.dart';
import '../../../data/model/product_model.dart';

class ProductDetailsInfo extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsInfo({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          textAlign: TextAlign.right,
          style: AppTextStyles.title,
        ),
        const SizedBox(height: 6),
        Text(
          product.description,
          textAlign: TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: TextDirection.ltr,
          children: [
            Text(
              "ل.س / ${_unitLabel(product.unit)}",
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              _formatPrice(product.price),
              style: AppTextStyles.title.copyWith(
                fontSize: 24,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _unitLabel(String unit) {
    if (unit == "kg") return "كغ";
    return unit;
  }

  String _formatPrice(double value) {
    return value.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
        );
  }
}
