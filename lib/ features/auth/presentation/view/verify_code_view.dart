
import 'package:flutter/material.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/utils/app_style.dart';
import '../../../../core/utils/verify_flow.dart';
import '../../../../core/widget/custom_button.dart';
import 'widget/header_verify_code.dart';
import 'widget/otp_field.dart';

class Verifycodeview extends StatelessWidget {
   final VerifyFlow flow;
  const Verifycodeview({super.key,
   required this.flow,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const HeaderVerifyCode(),
              const SizedBox(height: 5),
              const Text("+966 5X XXX XXXX", style: AppTextStyles.subtitle),
              const SizedBox(height: 30),
              const OtpField(),
              const SizedBox(height: 20),
              const Text(
                "لم تستلم الرمز؟ ",
                style: AppTextStyles.caption,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "00:58",
                    style: AppTextStyles.subtitle.copyWith(fontSize: 14),
                  ),
                  const Text(
                    "  إعادة إرسال الرمز خلال",
                    style: AppTextStyles.caption2,
                  ),
                ],
              ),
              const Spacer(),
              // CustomButton(
              //   text: (" تأكيد الرمز"),
              //   onPressed: () {
              //     Navigator.pushNamed(context, AppRouter.resetPassword);
              //   },
              // ),

                /// 🔥 زر التأكيد
              CustomButton(
                text: "تأكيد الرمز",
                onPressed: () {
                  if (flow == VerifyFlow.register) {
                    /// 👤 تسجيل → Home
                    Navigator.pushNamed(context, AppRouter.register);
                  } else {
                    /// 🔒 نسيان كلمة السر → Reset Password
                    Navigator.pushNamed(
                        context, AppRouter.resetPassword);
                  }
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
