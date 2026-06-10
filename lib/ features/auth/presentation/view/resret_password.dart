import 'package:customerapp/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widget/custom_button.dart';
import '../manager/ResetPassword/reset_password_cubit.dart';
import 'widget/reset_password_body.dart';
import 'widget/reset_password_header.dart';

class ResetPassword extends StatefulWidget {
  final String token;

  const ResetPassword({
    super.key,
    required this.token,
  });

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final _formKey = GlobalKey<FormState>();

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();
  bool isValid = false;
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

      context.read<ResetPasswordCubit>().resetPassword(
            token: widget.token,
            password: passwordController.text.trim(),
            confirmPassword: confirmPasswordController.text.trim(),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
        listener: (context, state) {
          if (state is ResetPasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.loginPage,
              (route) => false,
            );
          }

          if (state is ResetPasswordFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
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
                          onValidationChanged: (valid) {
                            setState(() {
                              isValid = valid;
                            });
                          },
                        ),
                        const SizedBox(height: 30),
                        BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                          builder: (context, state) {
                            return CustomButton(
                              text: state is ResetPasswordLoading
                                  ? "جارٍ الحفظ..."
                                  : "حفظ التغييرات",
                              onPressed:
                                  (state is ResetPasswordLoading || !isValid)
                                      ? null
                                      : submit,
                              icon: Icons.arrow_back,
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
