import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import 'terms_card.dart';

class TermsBody extends StatelessWidget {
  const TermsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(height: 20),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.backgroundgrey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.description,
                size: 40, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "اتفاقية الاستخدام",
          style: TextStyle(
            fontFamily: "Cairo",
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "يرجى قراءة الشروط والأحكام التالية بعناية قبل المتابعة في استخدام التطبيق والخدمات المقدمة",
          textAlign: TextAlign.right,
          style: TextStyle(
            fontFamily: "Cairo",
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.backgroundgrey,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            children: [
              TermsCard(
                title: "مقدمة عامة",
                number: 1,
                description:
                    "مرحباً بك في تطبيقنا لتوصيل الطلبات. باستخدامك لهذا التطبيق، فإنك توافق على الالتزام بالشروط والأحكام الموضحة أدناه. إذا كنت لا توافق على أي جزء من هذه الشروط، يرجى التوقف عن استخدام التطبيق فوراً",
              ),
              TermsCard(
                number: 2,
                title: "استخدام الخدمة",
                description:
                    "يجب أن يكون عمرك 18 عاماً أو أكثر لاستخدام \nخدماتنا\n\n"
                    "أنت مسؤول عن الحفاظ على سرية معلومات حسابك وكلمة المرور\n\n"
                    "يمنع استخدام التطبيق لأي اغراض غير قانونية \nأو احتيالية",
              ),
              TermsCard(
                number: 3,
                title: "الطلبات والدفع",
                description:
                    "جميع الأسعار المعروضة في التطبيق تشمل ضربية القيمة المضافة مالم يُنص على خلاف ذلك نحتفظ بالحق في تغيير الاسعار وتكاليف التوصيل في أي  وقت دون إشعار مسبق الدفع يتم عبر الوسائل المتاحة في التطبيق فقط",
              ),
              TermsCard(
                number: 4,
                title: "سياسة الإلغاء والاسترجاع",
                description:
                    "يمكنك إلغاء الطلب خلال 5 دقائق من تأكيده دون أي رسوم. بعد بدء المطعم في تجهيز الطلب، لا يمكن الإلغاء وقد يتم خصم قيمة الطلب كاملة",
              ),
            ],
          ),
        ),
        const SizedBox(height: 120),
      ],
    );
  }
}
