
import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/widget/custom_button.dart';
import 'widget/login_footer.dart';
import 'widget/login_header.dart';
import 'widget/login_password_section.dart';
import 'widget/login_phone_field_section.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final phoneFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    phoneFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void login() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      // TODO: Login logic
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            const SizedBox(height: 60),
                            const HeaderLogin(),
                            const SizedBox(height: 40),
                            PhoneFieldSection(
                              controller: phoneController,
                              focusNode: phoneFocus,
                              nextFocus: passwordFocus,
                            ),
                            const SizedBox(height: 20),
                            PasswordSection(
                              controller: passwordController,
                              focusNode: passwordFocus,
                              onSubmit: login,
                            ),
                            const SizedBox(height: 30),
                            CustomButton(
                              text: "تسجيل الدخول",
                              onPressed: login,
                              icon: Icons.arrow_back,
                            ),
                            const Spacer(),
                            const LoginFooter(),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
