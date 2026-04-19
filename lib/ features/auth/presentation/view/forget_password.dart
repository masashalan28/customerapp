
import 'package:flutter/material.dart';

import '../../../../core/utils/app_router.dart';
import '../../../../core/utils/verify_flow.dart';
import '../../../../core/widget/custom_button.dart';
import 'verify_code_view.dart';
import 'widget/header_forget_password.dart';
import 'widget/login_phone_field_section.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  final phoneFocus = FocusNode();
  final passwordFocus = FocusNode();
  final phoneController = TextEditingController();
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
              const HeaderForgetPassword(),
              const SizedBox(height: 30),
              PhoneFieldSection(
                controller: phoneController,
                focusNode: phoneFocus,
                nextFocus: passwordFocus,
              ),
              const SizedBox(
                height: 30,
              ),
              CustomButton(
                text: ("  أرسال الرمز"),
                onPressed: () {
                  // Navigator.pushNamed(context, AppRouter.verifyCodeView);
                  Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const Verifycodeview(
      flow: VerifyFlow.forgotPassword,
    ),
  ),
);
                },
                icon: Icons.arrow_back,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
