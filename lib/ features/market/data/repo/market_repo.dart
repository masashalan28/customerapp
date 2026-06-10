
import '../model/market_category_model.dart';

import '../model/market_model.dart';
import '../model/product_model.dart';

abstract class MarketRepo {
  Future<List<MarketModel>> getMarkets();

    Future<List<MarketCategoryModel>> getMarketCategories(
    int marketId,
  );

Future<List<ProductModel>> getProducts({
  required int marketId,
  required int categoryId,
});
}