import 'package:customerapp/core/utils/app_style.dart';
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
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.backgroundgrey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.description,
                size: 24, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 20),
        const Text("اتفاقية الاستخدام", style: AppTextStyles.subtitle2),
        const SizedBox(height: 10),
        const Text(
            "يرجى قراءة الشروط والأحكام التالية بعناية قبل المتابعة في استخدام التطبيق والخدمات المقدمة",
            textAlign: TextAlign.right,
            style: AppTextStyles.caption),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              TermsCard(
                title: "مقدمة عامة",
                number: 1,
                description: RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    text:
                        "مرحباً بك في تطبيقنا لتوصيل الطلبات. باستخدامك لهذا التطبيق، فإنك توافق على الالتزام بالشروط والأحكام الموضحة أدناه. إذا كنت لا توافق على أي جزء من هذه الشروط، يرجى التوقف عن استخدام التطبيق فوراً",
                    style: AppTextStyles.caption,
                  ),
                ),
              ),
              TermsCard(
                number: 2,
                title: "استخدام الخدمة",
                description: RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    text:
                        "يجب أن يكون عمرك 18 عاماً أو أكثر لاستخدام \nخدماتنا\n\n"
                        "أنت مسؤول عن الحفاظ على سرية معلومات حسابك وكلمة المرور\n\n"
                        "يمنع استخدام التطبيق لأي اغراض غير قانونية \nأو احتيالية",
                    style: AppTextStyles.caption,
                  ),
                ),
              ),
              TermsCard(
                number: 3,
                title: "الطلبات والدفع",
                description: RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    text:
                        "جميع الأسعار المعروضة في التطبيق تشمل ضربية القيمة المضافة مالم يُنص على خلاف ذلك نحتفظ بالحق في تغيير الاسعار وتكاليف التوصيل في أي  وقت دون إشعار مسبق الدفع يتم عبر الوسائل المتاحة في التطبيق فقط",
                    style: AppTextStyles.caption,
                  ),
                ),
              ),
              TermsCard(
                number: 4,
                title: "سياسة الإلغاء والاسترجاع",
                description: RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    text:
                        "يمكنك إلغاء الطلب خلال 5 دقائق من تأكيده دون أي رسوم. بعد بدء المطعم في تجهيز الطلب، لا يمكن الإلغاء وقد يتم خصم قيمة الطلب كاملة",
                    style: AppTextStyles.caption,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 120),
      ],
    );
  }
}
