import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/verify_flow.dart';
import '../../../../core/widget/custom_button.dart';
import '../manager/Register/auth_cubit.dart';
import '../manager/Register/auth_state.dart';
import 'verify_code_view.dart';
import 'widget/register_header_section.dart';
import 'widget/register_footer.dart';
import 'widget/register_name_fields_section.dart';
import 'widget/register_phone_password_section.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();

  final firstFocus = FocusNode();
  final lastFocus = FocusNode();
  final phoneFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    phone.dispose();
    password.dispose();
    firstFocus.dispose();
    lastFocus.dispose();
    phoneFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Verifycodeview(
                flow: VerifyFlow.register,
                
                phone:phone.text,
              ),
            ),
          );
        }

        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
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
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              const SizedBox(height: 30),
                              const RegisterHeaderSection(),
                              const SizedBox(height: 30),
                              NameFieldsSection(
                                firstName: firstName,
                                lastName: lastName,
                                firstFocus: firstFocus,
                                lastFocus: lastFocus,
                                nextFocus: phoneFocus,
                              ),
                              const SizedBox(height: 15),
                              PhonePasswordSection(
                                phone: phone,
                                password: password,
                                phoneFocus: phoneFocus,
                                passwordFocus: passwordFocus,
                                onSubmit: submit,
                              ),
                              const SizedBox(height: 30),
                              BlocBuilder<AuthCubit, AuthState>(
                                builder: (context, state) {
                                  return CustomButton(
                                    text: state is AuthLoading
                                        ? "جارٍ التحميل..."
                                        : " التالي ",
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        context.read<AuthCubit>().register(
                                              firstName: firstName.text,
                                              lastName: lastName.text,
                                              phone: phone.text
                                              ,
                                              password: password.text,
                                              userType: "customer",
                                            );
                                      }
                                    },
                                    icon: Icons.arrow_back,
                                  );
                                },
                              ),
                              const SizedBox(height: 10),
                              const RegisterFooter(),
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
