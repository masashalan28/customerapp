// import 'package:flutter/material.dart';
// import '../../../data/model/market_category_model.dart';

// import 'subcategory_card.dart';

// class SubCategoryGrid extends StatelessWidget {
// final List<MarketCategoryModel> items;

//   const SubCategoryGrid({
//     super.key,
//     required this.items,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       itemCount: items.length,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: EdgeInsets.zero,
//       gridDelegate:
//           const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisSpacing: 14,
//         crossAxisSpacing: 14,
//         childAspectRatio: 0.78,
//       ),
//       itemBuilder: (context, index) {
//         final item = items[index];

//         return SubCategoryCard(
//           title: item.name,
//           image: item.image,
//           onTap: () {
//             Navigator.pushNamed(
//   context,
//   "/products_page",
//   arguments: {
//     "title": item.name,
//     "subcategoryId": item.id,
//   },
// );
//           },
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../data/model/market_category_model.dart';
import 'subcategory_card.dart';

class SubCategoryGrid extends StatelessWidget {
  final int marketId;
  final List<MarketCategoryModel> items;

  const SubCategoryGrid({
    super.key,
    required this.marketId,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return SubCategoryCard(
          title: item.name,
          image: item.image,
          onTap: () {
            Navigator.pushNamed(
              context,
              "/products_page",
              arguments: {
                "title": item.name,
                "marketId": marketId,
                "subcategoryId": item.id,
              },
            );
          },
        );
      },
    );
  }
}