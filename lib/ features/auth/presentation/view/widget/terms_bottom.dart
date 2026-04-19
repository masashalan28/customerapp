
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class TermsBottom extends StatelessWidget {
  final bool isAccepted;
  final Function(bool) onChanged;
  final VoidCallback onContinue;

  const TermsBottom({
    super.key,
    required this.isAccepted,
    required this.onChanged,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Checkbox(
                value: isAccepted,
                activeColor: AppColors.primary,
                onChanged: (val) => onChanged(val!),
              ),
              const Expanded(
                child: Text(
                  "لقد قرأت وأوافق على الشروط والأحكام",
                  textAlign: TextAlign.right,
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: isAccepted ? onContinue : null,
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith(
                  (states) => states.contains(MaterialState.disabled)
                      ? AppColors.secondry
                      : AppColors.primary,
                ),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                textDirection: TextDirection.rtl,
                children:  [
                  Text(
                    "متابعة",
                    style: TextStyle(
                      fontFamily: "Cairo",
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.background,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_back,
                    color: AppColors.background,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
