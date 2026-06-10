import 'package:flutter/material.dart';
import '../../../data/model/market_model.dart';
import 'market_card.dart';

class MarketsList extends StatelessWidget {
  final List<MarketModel> markets;

  const MarketsList({
    super.key,
    required this.markets,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemCount: markets.length,
      separatorBuilder: (_, __) => const SizedBox(height: 18),
      itemBuilder: (context, index) {
        return MarketCard(
          market: markets[index],
        );
      },
    );
  }
}