import 'package:cached_network_image/cached_network_image.dart';
import 'package:customerapp/%20features/market/data/model/market_model.dart';
import 'package:customerapp/core/constants/colors.dart';
import 'package:customerapp/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'market_status_badge.dart';

class MarketCard extends StatefulWidget {
  final MarketModel market;

  const MarketCard({
    super.key,
    required this.market,
  });

  @override
  State<MarketCard> createState() => _MarketCardState();
}

class _MarketCardState extends State<MarketCard> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 120),
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => scale = 0.98);
        },
        onTapCancel: () {
          setState(() => scale = 1);
        },
        onTapUp: (_) {
          setState(() => scale = 1);
        },
        onTap: widget.market.isOpen
            ? () {
                Navigator.pushNamed(
                  context,
                  "/market_department",
                  arguments: widget.market,
                  //وقت عملت بدون id مشي الحال
                );
              }
            : null,
        child: Opacity(
          opacity: widget.market.isOpen ? 1 : 0.75,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: AppColors.strock,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: widget.market.image,
                          height: 170,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(milliseconds: 250),
                          placeholder: (context, url) {
                            return Container(
                              color: AppColors.backgroundgrey,
                              child: const Center(
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              ),
                            );
                          },
                          errorWidget: (context, url, error) {
                            debugPrint("IMAGE ERROR => $url");
                            debugPrint("ERROR => $error");

                            return Container(
                              color: AppColors.backgroundgrey,
                              child: const Center(
                                child: Icon(Icons.image_not_supported),
                              ),
                            );
                          },
                        )
                        // Image.network(
                        //   widget.market.image,
                        //   height: 170,
                        //   width: double.infinity,
                        //   fit: BoxFit.cover,
                        //   loadingBuilder: (
                        //     context,
                        //     child,
                        //     loadingProgress,
                        //   ) {
                        //     if (loadingProgress == null) {
                        //       return child;
                        //     }

                        //     return Container(
                        //       height: 170,
                        //       alignment: Alignment.center,
                        //       color: Colors.grey.shade100,
                        //       child: const CircularProgressIndicator(),
                        //     );
                        //   },
                        //   errorBuilder: (_, __, ___) {
                        //     return Container(
                        //       height: 170,
                        //       color: Colors.grey.shade200,
                        //       alignment: Alignment.center,
                        //       child: const Icon(
                        //         Icons.image_not_supported,
                        //         size: 40,
                        //       ),
                        //     );
                        //   },
                        // ),
                        ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: MarketStatusBadge(
                        isOpen: widget.market.isOpen,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        widget.market.name,
                        style: AppTextStyles.subtitle2,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            widget.market.address,
                            style: AppTextStyles.caption
                                .copyWith(color: AppColors.textSecondary),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.location_on,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ],
                      ),
                    ],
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
