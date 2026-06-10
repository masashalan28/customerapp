

import '../../../data/model/market_model.dart';

abstract class MarketsState {}

class MarketsInitial extends MarketsState {}

class MarketsLoading extends MarketsState {}

class MarketsSuccess extends MarketsState {
  final List<MarketModel> markets;

  MarketsSuccess(this.markets);
}

class MarketsFailure extends MarketsState {
  final String message;

  MarketsFailure(this.message);
}