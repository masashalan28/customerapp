import 'package:customerapp/%20features/auth/presentation/view/widget/privacy_body.dart';
import 'package:customerapp/%20features/auth/presentation/view/widget/privacy_bottom.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/app_router.dart';
import 'widget/privacy_header.dart';


class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: PrivacyBottom(
        isAccepted: isAccepted,
        onChanged: (val) {
          setState(() {
            isAccepted = val;
          });
        },
        onContinue: () {
          Navigator.pushNamed(context, AppRouter.register);
        },
      ),
      body: const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
              physics:  BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: 25),
                HeaderPrivacy(),
                SizedBox(height: 20),
                PrivacyBody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
