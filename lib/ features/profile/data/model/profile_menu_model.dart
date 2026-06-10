import 'package:flutter/material.dart';

class ProfileMenuModel {
  final String title;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? color;
  final IconData? icon2;
  const ProfileMenuModel(
      {required this.title,
      this.icon,
      this.onTap,
      this.color,
       this.icon2});
}
