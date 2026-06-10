import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/app_router.dart';
import '../../../auth/presentation/manager/logout/logout_cubit.dart';
import '../../../auth/presentation/manager/logout/logout_state.dart';
import '../../data/model/profile_menu_model.dart';
import 'widget/profile_header.dart';
import 'widget/profile_section.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
  

    return BlocConsumer<LogoutCubit, LogoutState>(
      listener: (context, state) {
        if (state is LogoutSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRouter.loginPage,
            (route) => false,
          );
        } else if (state is LogoutFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
          final items = [
      ProfileMenuModel(
        title: "عناويني",
        icon: Icons.location_on,
        icon2: Icons.arrow_back_ios,
        onTap: () {},
      ),
      ProfileMenuModel(
        title: "طلباتي",
        icon: Icons.assignment,
        icon2: Icons.arrow_back_ios,
        onTap: () {},
      ),
      ProfileMenuModel(
        title: "الشروط والأحكام",
        icon: Icons.description,
        icon2: Icons.arrow_back_ios,
        onTap: () {},
      ),
      ProfileMenuModel(
        title: "سياسة الخصوصية",
        icon: Icons.shield,
        icon2: Icons.arrow_back_ios,
        onTap: () {},
      ),
      ProfileMenuModel(
        title: "المساعدة والدعم",
        icon: Icons.headset_mic_outlined,
        icon2: Icons.arrow_back_ios,
        onTap: () {},
      ),
      ProfileMenuModel(
            title: state is LogoutLoading
                ? "جارٍ تسجيل الخروج..."
                : "تسجيل الخروج",
            icon: Icons.logout,
            color: Colors.red,

            onTap: state is LogoutLoading
                ? () {}
                : () {
                    context.read<LogoutCubit>().logout();
                  },
          ),
        ];
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        const Hero(
                          tag: "profile_header",
                          child: ProfileHeader(),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOut,
                          child: ProfileSection(items: items),
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
