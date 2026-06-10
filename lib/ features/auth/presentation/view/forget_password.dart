import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/verify_flow.dart';
import '../../../../core/widget/animations/loading_skeleton.dart';
import '../../../../core/widget/custom_button.dart';
import '../manager/forget_password/forgetpassword_cubit.dart';
import '../manager/forget_password/forgetpassword_state.dart';
import 'verify_code_view.dart';
import 'widget/header_forget_password.dart';
import 'widget/login_phone_field_section.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final phoneFocus = FocusNode();

  final passwordFocus = FocusNode();

  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          if (state is ForgetPasswordLoading) {
           const LoadingSkeleton(height: 120);
          }

          if (state is ForgetPasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Verifycodeview(
                  flow: VerifyFlow.forgotPassword,
                  phone: phoneController.text,
                ),
              ),
            );
          }

          if (state is ForgetPasswordFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        child: Scaffold(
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
                  BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
                    builder: (context, state) {
                      return CustomButton(
                        text: state is ForgetPasswordLoading
                            ? "جارٍ إرسال الرمز..."
                            : "إرسال الرمز ",
                        onPressed: () {
                          final phone = phoneController.text.trim();
                          if (phone.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("أدخل رقم الهاتف")),
                            );
                            return;
                          }
                          context.read<ForgetPasswordCubit>().sendCode(phone);
                        },
                        icon: Icons.arrow_back,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ));
  }
}
