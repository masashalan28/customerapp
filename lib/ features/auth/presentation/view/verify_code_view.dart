import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/utils/app_style.dart';
import '../../../../core/utils/verify_flow.dart';
import '../../../../core/widget/custom_button.dart';
import '../manager/verifyphonecode/verify_phone_cubit.dart';
import '../manager/verifyphonecode/verify_phone_state.dart';
import 'widget/header_verify_code.dart';
import 'widget/otp_field.dart';

class Verifycodeview extends StatefulWidget {
  final VerifyFlow flow;
  final String phone;
  const Verifycodeview({
    super.key,
    required this.flow,
    required this.phone,
  });

  @override
  State<Verifycodeview> createState() => _VerifycodeviewState();
}

class _VerifycodeviewState extends State<Verifycodeview> {
  String otp = "";
  static const int _initialSeconds = 90;
  late int _remainingSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = _initialSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remainingSeconds <= 0) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingSeconds--;
      });
    });
  }

  String get _formattedTimer {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyPhoneCubit, VerifyPhoneState>(
        listener: (context, state) {
          if (state is VerifySuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            if (widget.flow == VerifyFlow.register) {
              Navigator.pushNamed(
                context,
                AppRouter.loginPage,
              );
            } else {
              Navigator.pushNamed(
                context,
                AppRouter.resetPassword,
                arguments: {
                  "phone": widget.phone,
                  "token": state.resetToken,
                },
              );
            }
          }

          if (state is VerifyFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is VerifyResendSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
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
                  const HeaderVerifyCode(),
                  const SizedBox(height: 5),
                  Text("+963${widget.phone}", style: AppTextStyles.subtitle),
                  const SizedBox(height: 30),
                  OtpField(
                    onChanged: (value) {
                      otp = value;
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "لم تستلم الرمز؟ ",
                    style: AppTextStyles.caption,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formattedTimer,
                        style: AppTextStyles.subtitle.copyWith(fontSize: 14),
                      ),
                      const SizedBox(width: 5),
                      _remainingSeconds == 0
                          ? GestureDetector(
                              onTap: () {
                                context.read<VerifyPhoneCubit>().resendCode(
                                      phone: widget.phone,
                                    );
                                setState(() {
                                  _remainingSeconds = _initialSeconds;
                                });
                                _startCountdown();
                              },
                              child: const Text(
                                "إعادة إرسال الرمز",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : const Text(
                              "إعادة إرسال الرمز خلال",
                              style: AppTextStyles.caption2,
                            ),
                    ],
                  ),
                  const Spacer(),
                  BlocBuilder<VerifyPhoneCubit, VerifyPhoneState>(
                    builder: (context, state) {
                      return CustomButton(
                        text: state is VerifyLoading
                            ? "جارٍ التحميل..."
                            : " تأكيد الرمز   ",
                        onPressed: () {
                          final trimmedCode = otp.trim();

                          if (trimmedCode.length != 5) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text("الرجاء إدخال رمز مكوّن من 5 أرقام."),
                              ),
                            );
                            return;
                          }

                          if (widget.flow == VerifyFlow.register) {
                            context.read<VerifyPhoneCubit>().verifyPhoneCode(
                                  phone: widget.phone,
                                  code: trimmedCode,
                                );
                          } else {
                            context.read<VerifyPhoneCubit>().verifyResetCode(
                                  phone: widget.phone,
                                  code: trimmedCode,
                                );
                          }
                        },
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
