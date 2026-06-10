// import 'package:flutter/material.dart';

// import '../../../data/model/product_model.dart';

// import 'product_card.dart';

// class ProductsGrid extends StatelessWidget {
//   final List<ProductModel> products;

//   const ProductsGrid({
//     super.key,
//     required this.products,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SliverGrid(
//       delegate: SliverChildBuilderDelegate(
//         (context, index) {
//           return ProductCard(
//             product: products[index],
//           );
//         },
//         childCount: products.length,
//       ),

//       gridDelegate:
//           SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,

//         mainAxisSpacing: 16,
//         crossAxisSpacing: 16,

//         childAspectRatio:
//             MediaQuery.of(context).size.width <
//                     380
//                 ? 0.58
//                 : 0.63,
//       ),
//     );
//   }
// }

// products_grid.dart

import 'package:flutter/material.dart';

import '../../../data/model/product_model.dart';
import '../product_details_page.dart';
import 'product_card.dart';

class ProductsGrid extends StatefulWidget {
  final List<ProductModel> products;

  const ProductsGrid({
    super.key,
    required this.products,
  });

  @override
  State<ProductsGrid> createState() => _ProductsGridState();
}

class _ProductsGridState extends State<ProductsGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: widget.products.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio:
            MediaQuery.of(context).size.width < 380
                ? 0.60
                : 0.66,
      ),
     itemBuilder: (context, index) {
        final product = widget.products[index];

        return ProductCard(
          product: product,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailsPage(
                  product: product,
                ),
              ),
            );
          },
        );
      },
    );
  }
}