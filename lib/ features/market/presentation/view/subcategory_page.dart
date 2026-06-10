import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import '../../data/model/market_category_model.dart';
import 'widget/subcategory_grid.dart';
import 'widget/subcategory_header.dart';

// class SubCategoryPage extends StatelessWidget {
//   final String title;

//   final List<MarketCategoryModel> subCategories;

//   const SubCategoryPage({
//     super.key,
//     required this.title,
//     required this.subCategories,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 20,
//           ),
//           child: CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverToBoxAdapter(
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 20),
//                     SubcategoryHeader(
//                       title: title,
//                     ),
//                     const SizedBox(height: 24),
//                   ],
//                 ),
//               ),
//               SliverToBoxAdapter(
//                 child: SubCategoryGrid(
//                   items: subCategories,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class SubCategoryPage extends StatelessWidget {
  final String title;
  final int marketId;
  final List<MarketCategoryModel> subCategories;

  const SubCategoryPage({
    super.key,
    required this.title,
    required this.marketId,
    required this.subCategories,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    SubcategoryHeader(
                      title: title,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: SubCategoryGrid(
                  marketId: marketId,
                  items: subCategories,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}