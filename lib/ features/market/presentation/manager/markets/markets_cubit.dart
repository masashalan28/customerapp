import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/market_repo.dart';
import 'markets_state.dart';

class MarketsCubit extends Cubit<MarketsState> {
  final MarketRepo repo;

  MarketsCubit(this.repo) : super(MarketsInitial());

  Future<void> getMarkets() async {
    emit(MarketsLoading());

    try {
      final markets = await repo.getMarkets();

      emit(MarketsSuccess(markets));
    } catch (e) {
      emit(
        MarketsFailure(
          e.toString().replaceFirst("Exception: ", ""),
        ),
      );
    }
  }
}