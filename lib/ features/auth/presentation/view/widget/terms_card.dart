import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class TermsCard extends StatelessWidget {
  final int number;
  final String title;
  final String description;

  const TermsCard({
    super.key,
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundgrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: "Cairo",
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 20 / 16,
                  letterSpacing: 0,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.ggg,
                child: Text(
                  "$number",
                  style: const TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    height: 16 / 12,
                    letterSpacing: 0,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            description,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: "Cairo",
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 20 / 14,
              letterSpacing: 0,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
