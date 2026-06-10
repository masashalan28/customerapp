import 'package:flutter/material.dart';

class AnimatedButtonWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const AnimatedButtonWrapper({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  State<AnimatedButtonWrapper> createState() =>
      _AnimatedButtonWrapperState();
}

class _AnimatedButtonWrapperState
    extends State<AnimatedButtonWrapper> {
  double scale = 1;

  void _onTapDown(TapDownDetails details) {
    setState(() => scale = 0.96);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => scale = 1);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: () {
        setState(() => scale = 1);
      },
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}