import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/widget/animations/animated_button_wrapper.dart';
import '../../../../core/widget/custom_button.dart';
import '../manager/Register/auth_cubit.dart';
import '../manager/Register/auth_state.dart';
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

      context.read<AuthCubit>().login(
            phone: phoneController.text,
            password: passwordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoginSuccess) {
          Navigator.pushReplacementNamed(context, "/market_page");
        }

        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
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
                    physics: const BouncingScrollPhysics(),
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
                              BlocBuilder<AuthCubit, AuthState>(
                                builder: (context, state) {
                                  return AnimatedButtonWrapper(
                                    onTap: login,
                                    child: CustomButton(
                                      text: state is AuthLoading
                                          ? "جارٍ التحميل..."
                                          : " تسجيل الدخول  ",
                                      onPressed: login,
                                      icon: Icons.arrow_back,
                                    ),
                                  );
                                },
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
      ),
    );
  }
}
