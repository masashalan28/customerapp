// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../../data/model/product_model.dart';
// import 'products_state.dart';

// class ProductsCubit extends Cubit<ProductsState> {
//   ProductsCubit() : super(ProductsInitial());

//   Future<void> getProducts() async {
//     emit(ProductsLoading());

//     await Future.delayed(
//       const Duration(seconds: 2),
//     );

//     emit(
//       ProductsSuccess(
//         [
//           const ProductModel(
//             id: 1,
//             name: 'طماطم طازجة',
//             image: "assets/images/loading.png",
//             price: 4000,
//             unit: 'كغ',
//             description: 'متوفر بكمية اليوم',
//           ),
//           const ProductModel(
//             id: 2,
//             name: 'خيار بلدي',
//             image: "assets/images/loading.png",
//             price: 4000,
//             unit: 'كغ',
//             description: 'متوفر بكمية اليوم',
//           ),
//           const ProductModel(
//             id: 3,
//             name: 'موز صومالي',
//             image: "assets/images/loading.png",
//             price: 4000,
//             unit: 'كغ',
//             description: 'متوفر بكمية اليوم',
//           ),
//           const ProductModel(
//             id: 4,
//             name: 'خس',
//             image: "assets/images/loading.png",
//             price: 4000,
//             unit: 'قطعة',
//             description: 'متوفر بكمية اليوم',
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo/market_repo.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final MarketRepo repo;

  ProductsCubit(this.repo)
      : super(ProductsInitial());

  Future<void> getProducts({
    required int marketId,
    required int categoryId,
  }) async {
    emit(ProductsLoading());

    try {
      final products =
          await repo.getProducts(
        marketId: marketId,
        categoryId: categoryId,
      );

      emit(
        ProductsSuccess(products),
      );
    } catch (e) {
      emit(
        ProductsFailure(
          e.toString(),
        ),
      );
    }
  }
}