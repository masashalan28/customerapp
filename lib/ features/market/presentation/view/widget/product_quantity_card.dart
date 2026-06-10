import 'package:flutter/material.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/utils/app_style.dart';

class ProductQuantityCard extends StatelessWidget {
  final double quantity;
  final String unit;
  final double totalPrice;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onAddToCart;

  const ProductQuantityCard({
    super.key,
    required this.quantity,
    required this.unit,
    required this.totalPrice,
    required this.onIncrease,
    required this.onDecrease,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 48,
            width: double.infinity,
            child: _QuantitySelector(
              quantity: quantity,
              onIncrease: onIncrease,
              onDecrease: onDecrease,
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            height: 56,
            width: double.infinity,
            child: _AddToCartButton(
              totalPrice: totalPrice,
              onTap: onAddToCart,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final double quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const _QuantitySelector({
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.ltr,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _CircleActionButton(
          icon: Icons.add,
          backgroundColor: const Color(0xffC7653D),
          iconColor: Colors.white,
          onTap: onIncrease,
        ),

        const SizedBox(width: 24),

        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: child,
            );
          },
          child: Text(
            _formatQuantity(quantity),
            key: ValueKey(quantity),
            style: AppTextStyles.title.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ),

        const SizedBox(width: 24),

        _CircleActionButton(
          icon: Icons.remove,
          backgroundColor: const Color(0xffF5F6F7),
          iconColor: AppColors.textPrimary,
          onTap: onDecrease,
        ),
      ],
    );
  }

  String _formatQuantity(double value) {
    if (value % 1 == 0) {
      return value.toStringAsFixed(0);
    }

    return value.toStringAsFixed(1);
  }
}

class _CircleActionButton extends StatefulWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  State<_CircleActionButton> createState() => _CircleActionButtonState();
}

class _CircleActionButtonState extends State<_CircleActionButton> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: (_) => setState(() => scale = 0.90),
        onTapCancel: () => setState(() => scale = 1),
        onTapUp: (_) => setState(() => scale = 1),
        onTap: widget.onTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            widget.icon,
            size: 21,
            color: widget.iconColor,
          ),
        ),
      ),
    );
  }
}

class _AddToCartButton extends StatefulWidget {
  final double totalPrice;
  final VoidCallback onTap;

  const _AddToCartButton({
    required this.totalPrice,
    required this.onTap,
  });

  @override
  State<_AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<_AddToCartButton> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: (_) => setState(() => scale = 0.97),
        onTapCancel: () => setState(() => scale = 1),
        onTapUp: (_) => setState(() => scale = 1),
        onTap: widget.onTap,
        child: Container(
          height: 56,
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
          decoration: BoxDecoration(
            color: const Color(0xffC7653D),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 20,
              ),

              const SizedBox(width: 8),

              const Text(
                "أضف إلى السلة",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),

              const Spacer(),

              Text(
                "${_formatPrice(widget.totalPrice)} ل.س",
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatPrice(double value) {
    return value.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
        );
  }
}