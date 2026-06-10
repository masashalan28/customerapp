import 'package:customerapp/%20features/market/data/model/market_model.dart';
import 'package:customerapp/core/network/api_service.dart';
import '../model/market_category_model.dart';

import '../model/product_model.dart';
import 'market_repo.dart';

class MarketRepoImpl implements MarketRepo {
  final ApiService apiService;

  MarketRepoImpl(this.apiService);
  @override
  Future<List<MarketModel>> getMarkets() async {
    try {
      final response = await apiService.get(
        url: "/api/customer/markets",
      );

      final List data = response.data["data"];

      return data
          .map((e) => MarketModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception("فشل بجلب الماركتات");
    }
  }


   @override
  Future<List<MarketCategoryModel>> getMarketCategories(
    int marketId,
  ) async {
    final response = await apiService.get(
      url: "/api/customer/markets/$marketId/categories",
    );

    final List data = response.data["data"];

    return data
        .map(
          (e) => MarketCategoryModel.fromJson(e),
        )
        .toList();
  }

@override
Future<List<ProductModel>> getProducts({
  required int marketId,
  required int categoryId,
}) async {
  final response = await apiService.get(
    url:
        "/api/customer/markets/$marketId/categories/$categoryId/products",
  );

  final List data =
      response.data["data"];

  return data
      .map(
        (e) => ProductModel.fromJson(e),
      )
      .toList();
}

}