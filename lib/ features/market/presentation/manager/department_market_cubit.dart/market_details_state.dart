import '../../../data/model/market_category_model.dart';

abstract class MarketDetailsState {}

class MarketDetailsInitial extends MarketDetailsState {}

class MarketDetailsLoading extends MarketDetailsState {}

class MarketDetailsSuccess extends MarketDetailsState {
  final List<MarketCategoryModel> categories;

  MarketDetailsSuccess(this.categories);
}

class MarketDetailsFailure extends MarketDetailsState {
  final String message;

  MarketDetailsFailure(this.message);
}