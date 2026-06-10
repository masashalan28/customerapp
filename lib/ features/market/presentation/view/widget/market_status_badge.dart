import 'package:customerapp/core/constants/colors.dart';
import 'package:flutter/material.dart';

class MarketStatusBadge extends StatelessWidget {
  final bool isOpen;

  const MarketStatusBadge({
    super.key,
    required this.isOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: isOpen ? AppColors.opencolor : AppColors.redcolor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOpen ? Icons.circle : Icons.lock,
            size: 12,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            isOpen ? "مفتوح" : "مغلق",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontFamily: "Cairo",
            ),
          ),
        ],
      ),
    );
  }
}
