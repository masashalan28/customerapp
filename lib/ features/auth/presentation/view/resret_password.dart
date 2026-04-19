
import 'package:flutter/material.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/widget/custom_button.dart';
import 'widget/body_reset_password.dart';
import 'widget/header_reset_password.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final _formKey = GlobalKey<FormState>();

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    super.dispose();
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus(); 

      Navigator.pushNamed(context, AppRouter.verifyCodeView);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: GestureDetector(
          onTap: () =>
              FocusScope.of(context).unfocus(), 
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    const HeaderResetPassword(),

                    const SizedBox(height: 30),

              
                    BodyResetPassword(
                      password: passwordController,
                      confirmPassword: confirmPasswordController,
                      passwordFocus: passwordFocus,
                      confirmPasswordFocus: confirmPasswordFocus,
                      onSubmit: submit,
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      text: " حفظ التغييرات",
                      onPressed: submit,
                      icon: Icons.arrow_back,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
