// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../manager/products/products_cubit.dart';
// import '../manager/products/products_state.dart';
// import 'widget/products_grid.dart';
// import 'widget/products_header.dart';

// class ProductsPage extends StatefulWidget {
//   final String title;
//   final int subcategoryId;
//   const ProductsPage({
//     super.key,
//     required this.title,
//     required this.subcategoryId,
//   });

//   @override
//   State<ProductsPage> createState() => _ProductsPageState();
// }

// class _ProductsPageState extends State<ProductsPage> {
//   @override
//   void initState() {
//     super.initState();

//     context.read<ProductsCubit>().getProducts();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F7F7),
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 18,
//             ),
//             child: CustomScrollView(
//               physics: const BouncingScrollPhysics(),
//               slivers: [
//                 SliverToBoxAdapter(
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 14),
//                       ProductsHeader(
//                         title: widget.title,
//                       ),
//                       const SizedBox(height: 26),
//                     ],
//                   ),
//                 ),
//                 BlocBuilder<ProductsCubit, ProductsState>(
//                   builder: (context, state) {
//                     if (state is ProductsSuccess) {
//                       return ProductsGrid(
//                         products: state.products,
//                       );
//                     }

//                     return const SliverToBoxAdapter(
//                       child: SizedBox(),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// products_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/colors.dart';
import '../manager/products/products_cubit.dart';
import '../manager/products/products_state.dart';
import 'widget/products_grid.dart';
import 'widget/products_header.dart';
import 'widget/products_loading_grid.dart';

class ProductsPage extends StatefulWidget {
  final int subcategoryId;
  final String title;
final int marketId;
const ProductsPage({
  super.key,
  required this.marketId,
  required this.subcategoryId,
  required this.title,
});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();

   context.read<ProductsCubit>().getProducts(
      marketId: widget.marketId,
      categoryId: widget.subcategoryId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    ProductsHeader(
                      title: widget.title,
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsLoading) {
                    return const SliverToBoxAdapter(
                      child: ProductsLoadingGrid(),
                    );
                  }

                  if (state is ProductsFailure) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Text(state.message),
                      ),
                    );
                  }

                  if (state is ProductsSuccess) {
                    return SliverToBoxAdapter(
                      child: ProductsGrid(
                        products: state.products,
                      ),
                    );
                  }

                  return const SliverToBoxAdapter(
                    child: SizedBox(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}