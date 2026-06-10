import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class SubcategoryHeader extends StatefulWidget {
  final String title;
  const SubcategoryHeader({super.key, required this.title});

  @override
  State<SubcategoryHeader> createState() => _SubcategoryHeaderState();
}

class _SubcategoryHeaderState extends State<SubcategoryHeader> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Text(widget.title, style: AppTextStyles.subtitle2),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: AppColors.backgroundgrey,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_forward,
                  color: AppColors.textPrimary,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
