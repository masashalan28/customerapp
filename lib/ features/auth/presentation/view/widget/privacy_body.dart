import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/widget/animations/animated_fade_slide.dart';
import 'terms_card.dart';

class PrivacyBody extends StatelessWidget {
  const PrivacyBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.backgroundgrey,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              AnimatedFadeSlide(
                delay: const Duration(milliseconds: 100),
                child: TermsCard(
                  title: " البيانات التي نجمعها",
                  number: 1,
                  description: RichText(
                    textAlign: TextAlign.right,
                    text: TextSpan(
                      style: AppTextStyles.caption,
                      children: [
                        TextSpan(
                          text: "المعلومات الشخصية: ",
                          style: AppTextStyles.subtitle.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        const TextSpan(
                          text: "مثل الاسم، رقم الهاتف عند إنشاء الحساب.\n\n",
                        ),
                        TextSpan(
                          text: "بيانات الموقع: ",
                          style: AppTextStyles.subtitle.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        const TextSpan(
                          text:
                              "نجمع بيانات موقعك الجغرافي (\u200FGPS\u200F) لنتمكن من تحديد عناوين التوصيل بدقة وتتبع الطلب من المطعم إلى باب منزلك.",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AnimatedFadeSlide(
                delay: const Duration(milliseconds: 250),
                child: TermsCard(
                  title: "كيف نستخدم بياناتك",
                  number: 2,
                  description: RichText(
                    textAlign: TextAlign.right,
                    text: const TextSpan(
                      text:
                          "تسهيل عملية توصيل الطلبات وربطك مع\nالسائقين والمطاعم\n\nإرسال إشعارات حول حالة الطلب، العروض\nالحصرية، والتحديثات المهمة\n\nتحسين أداء التطبيق وحل المشكلات التقنية",
                      style: AppTextStyles.caption,
                    ),
                  ),
                ),
              ),
              AnimatedFadeSlide(
                delay: const Duration(milliseconds: 400),
                child: TermsCard(
                  title: "مشاركة البيانات",
                  number: 3,
                  description: RichText(
                    textAlign: TextAlign.right,
                    text: const TextSpan(
                      text:
                          "نشارك اسمك، رقم هاتفك، وعنوانك مع السائق والمطعم لضمان وصول الطلب إليك فقط\n\nلا نقوم ببيع بياناتك الشخصية لأي جهات\n خارجية لأغراض تسويقية",
                      style: AppTextStyles.caption,
                    ),
                  ),
                ),
              ),
              AnimatedFadeSlide(
                delay: const Duration(milliseconds: 550),
                child: TermsCard(
                  title: "أمن البيانات",
                  number: 4,
                  description: RichText(
                    textAlign: TextAlign.right,
                    text: const TextSpan(
                      text:
                          "نستخدم تقنيات تشفير متطورة لحماية معلوماتك الحساسة ومنع الوصول غير المصرح به إليها",
                      style: AppTextStyles.caption,
                    ),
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
