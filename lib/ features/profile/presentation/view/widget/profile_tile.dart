import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class ProfileTile extends StatefulWidget {
  final String title;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? color;
  final IconData? icon2;

  const ProfileTile({
    super.key,
    required this.title,
    this.icon,
    this.onTap,
    this.color,
    required this.icon2,
  });

  @override
  State<ProfileTile> createState() => _ProfileTileState();
}

class _ProfileTileState extends State<ProfileTile>
    with SingleTickerProviderStateMixin {
  double scale = 1;

  void _onTapDown(TapDownDetails details) {
    setState(() => scale = 0.97);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => scale = 1);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 120),
      scale: scale,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapCancel: () => setState(() => scale = 1),
        onTapUp: _onTapUp,
        onTap: widget.onTap,
        child: Column(
          children: [
            Container(
              height: 72,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.strock)),
              child: Row(
                children: [
                  Icon(
                    widget.icon2,
                    size: 16,
                    color: AppColors.lastdarajeh,
                  ),
                  const Spacer(),
                  Text(widget.title,
                      style: TextStyle(
                        fontFamily: "Cairo",
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        height: 20 / 16,
                        color: widget.color ?? AppColors.textPrimary,
                      )),
                  const SizedBox(width: 12),
                  Container(
                    width: 40,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.backgroundgrey,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      widget.icon,
                      size: 24,
                      color: widget.color ?? AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
