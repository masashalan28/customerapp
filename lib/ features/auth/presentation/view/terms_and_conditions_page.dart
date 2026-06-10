import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/app_router.dart';
import 'widget/terms_body.dart';
import 'widget/terms_bottom.dart';
import 'widget/terms_header.dart';

class TermsAndConditionsPage extends StatefulWidget {
  const TermsAndConditionsPage({super.key});

  @override
  State<TermsAndConditionsPage> createState() => _TermsAndConditionsPageState();
}

class _TermsAndConditionsPageState extends State<TermsAndConditionsPage> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: TermsBottom(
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
                SizedBox(height: 20),
                TermsHeader(),
                 TermsBody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
