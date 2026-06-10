import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo/market_repo.dart';

import 'market_details_state.dart';

class MarketDetailsCubit extends Cubit<MarketDetailsState> {
  final MarketRepo repo;

  MarketDetailsCubit(this.repo)
      : super(MarketDetailsInitial());

  Future<void> getMarketCategories(
    int marketId,
  ) async {
    emit(MarketDetailsLoading());

    try {
      final categories =
          await repo.getMarketCategories(marketId);

      emit(
        MarketDetailsSuccess(categories),
      );
    } catch (e) {
      emit(
        MarketDetailsFailure(
          e.toString(),
        ),
      );
    }
  }
}