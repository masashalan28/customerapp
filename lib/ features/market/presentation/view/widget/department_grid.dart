import 'package:flutter/material.dart';
import '../../../../../core/utils/app_router.dart';
import '../../../data/model/market_category_model.dart';
import 'department_card.dart';

// class CategoryGrid extends StatelessWidget {
//   final List<MarketCategoryModel> categories;
//   final bool marketIsOpen;

//   const CategoryGrid({
//     super.key,
//     required this.categories,
//     required this.marketIsOpen,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       itemCount: categories.length,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: EdgeInsets.zero,
//       gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 14,
//         mainAxisSpacing: 14,
//       childAspectRatio: MediaQuery.of(context).size.width < 380
//     ? 0.82
//     : 0.92,
//       ),
//       itemBuilder: (context, index) {
//         final category = categories[index];

//         return CategoryCard(
//           category: category,
//           marketIsOpen: marketIsOpen,
//    onTap: () {
//   Navigator.pushNamed(
//     context,
//     AppRouter.subCategoryPage,
//   arguments: {
//   "title": category.name,
//   "subCategories": category.children,
// },
//   );
// },
//         );
//       },
//     );
//   }
// }
class CategoryGrid extends StatelessWidget {
  final List<MarketCategoryModel> categories;
  final bool marketIsOpen;
  final int marketId;

  const CategoryGrid({
    super.key,
    required this.categories,
    required this.marketIsOpen,
    required this.marketId,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: categories.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio:
            MediaQuery.of(context).size.width < 380
                ? 0.82
                : 0.92,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];

        return CategoryCard(
          category: category,
          marketIsOpen: marketIsOpen,
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRouter.subCategoryPage,
              arguments: {
                "title": category.name,
                "marketId": marketId,
                "subCategories": category.children,
              },
            );
          },
        );
      },
    );
  }
}