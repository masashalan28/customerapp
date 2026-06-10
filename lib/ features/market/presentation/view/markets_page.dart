import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import 'widget/market_header.dart';
import 'widget/market_search_bar.dart';
import 'widget/markets_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/servise_locator.dart';
import '../manager/markets/markets_cubit.dart';
import '../manager/markets/markets_state.dart';


class MarketsPage extends StatelessWidget {
  const MarketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MarketsCubit>()..getMarkets(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 14),
                const MarketHeader(),
                const SizedBox(height: 24),
                const MarketSearchBar(),
                const SizedBox(height: 24),

                Expanded(
                  child: BlocBuilder<MarketsCubit, MarketsState>(
                    builder: (context, state) {
                      if (state is MarketsLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (state is MarketsFailure) {
                        return Center(
                          child: Text(state.message),
                        );
                      }

                      if (state is MarketsSuccess) {
                        if (state.markets.isEmpty) {
                          return const Center(
                            child: Text("لا يوجد ماركتات حالياً"),
                          );
                        }

                        return MarketsList(
                          markets: state.markets,
                        );
                      }

                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}