import 'package:flutter/material.dart';

import '../../../../core/constants/colors.dart';
import '../../data/model/product_model.dart';
import 'widget/product_details_header.dart';
import 'widget/product_details_image.dart';
import 'widget/product_details_info.dart';
import 'widget/product_quantity_card.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late double quantity;

  @override
  void initState() {
    super.initState();
    quantity = widget.product.incrementQuantity;
  }

  void increaseQuantity() {
    setState(() {
      quantity += widget.product.incrementQuantity;
    });
  }

  void decreaseQuantity() {
    if (quantity <= widget.product.incrementQuantity) return;

    setState(() {
      quantity -= widget.product.incrementQuantity;
    });
  }

  double get totalPrice => widget.product.price * quantity;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 18),
              const ProductDetailsHeader(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: AppColors.background,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                    child: Column(
                      children: [
                        ProductDetailsImage(
                          imageUrl: widget.product.image,
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: ProductDetailsInfo(
                            product: widget.product,
                          ),
                        ),
                        const SizedBox(height: 110),
                      ],
                    ),
                  ),
                ),
              ),
              ProductQuantityCard(
                quantity: quantity,
                unit: widget.product.unit,
                totalPrice: totalPrice,
                onIncrease: increaseQuantity,
                onDecrease: decreaseQuantity,
                onAddToCart: () {
                  // TODO: Add to cart cubit later
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
