import 'package:customerapp/%20features/profile/data/model/profile_menu_model.dart';

import 'package:flutter/material.dart';

import 'profile_tile.dart';

class ProfileSection extends StatelessWidget {
  final List<ProfileMenuModel> items;

  const ProfileSection({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        items.length,
        (index) {
          final item = items[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: ProfileTile(
              title: item.title,
              icon: item.icon,
              onTap: item.onTap,
              color: item.color,
              icon2: item.icon2,
            ),
          );
        },
      ),
    );
  }
}
