import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';

class MarketOpenBadge extends StatelessWidget {
  final bool isOpen;

  const MarketOpenBadge({
    super.key,
    required this.isOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isOpen ? AppColors.opencolor : AppColors.redcolor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            isOpen ? "مفتوح" : "مغلق",
            style: const TextStyle(
              fontFamily: "Cairo",
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.background,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
