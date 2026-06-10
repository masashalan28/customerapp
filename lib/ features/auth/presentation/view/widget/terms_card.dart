import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/widget/animations/animated_fade_slide.dart';

class TermsCard extends StatelessWidget {
  final int number;
  final String title;
  final Widget description;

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
              AnimatedFadeSlide(
                delay: Duration(milliseconds: 100),
                child: Text(
                  title,
                  style: AppTextStyles.subtitle,
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.ggg,
                child: Text("$number",
                    style: AppTextStyles.subtitle.copyWith(
                      fontSize: 12,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedFadeSlide(
              delay: const Duration(milliseconds: 250), child: description),
        ],
      ),
    );
  }
}
