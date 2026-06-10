import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/app_style.dart';
import '../../data/model/market_model.dart';
import '../manager/department_market_cubit.dart/market_details_cubit.dart';
import '../manager/department_market_cubit.dart/market_details_state.dart';
import 'widget/department_details_info_card.dart';
import 'widget/department_grid.dart';
import 'widget/department_header_image.dart';

class MarketDetailsPage extends StatefulWidget {
  final MarketModel market;
final int marketId;
  const MarketDetailsPage({
    super.key,
      required this.marketId,
    required this.market,
  });

  @override
  State<MarketDetailsPage> createState() =>
      _MarketDetailsPageState();
}

class _MarketDetailsPageState
    extends State<MarketDetailsPage> {
  @override
  void initState() {
    super.initState();

    context
        .read<MarketDetailsCubit>()
        .getMarketCategories(widget.marketId);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: CustomScrollView(
            physics:
                const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    MarketDetailsHeaderImage(
                      imageUrl: widget.market.image,
                    ),

                    MarketInfoCard(
                      market: widget.market,
                    ),

                    Transform.translate(
                      offset: const Offset(0, -18),
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "الأقسام",
                              style:
                                  AppTextStyles.subtitle2,
                            ),

                            const SizedBox(
                              height: 14,
                            ),

                            BlocBuilder<
                                MarketDetailsCubit,
                                MarketDetailsState>(
                              builder:
                                  (context, state) {
                                if (state
                                    is MarketDetailsLoading) {
                                  return const Center(
                                    child:
                                        CircularProgressIndicator(),
                                  );
                                }

                                if (state
                                    is MarketDetailsFailure) {
                                  return Center(
                                    child: Text(
                                      state.message,
                                    ),
                                  );
                                }

                                if (state
                                    is MarketDetailsSuccess) {
                              return CategoryGrid(
  categories: state.categories,
  marketIsOpen: widget.market.isOpen,
  marketId: widget.marketId,
);
                                }

                                return const SizedBox();
                              },
                            ),

                            const SizedBox(
                              height: 32,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}