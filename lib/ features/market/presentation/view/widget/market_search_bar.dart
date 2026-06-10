import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class MarketSearchBar extends StatelessWidget {
  const MarketSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.strock,
        ),
      ),
      child: const TextField(
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: "...ابحث عن ماركت",
          hintStyle: TextStyle(color: AppColors.lastdarajeh),
          suffixIcon: Icon(
            Icons.search,
            color: AppColors.lastdarajeh,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
