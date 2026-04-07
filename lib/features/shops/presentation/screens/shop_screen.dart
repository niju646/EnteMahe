import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/routes/router_constants.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';
import 'package:mahe/core/utils/widgets/common_empty_card.dart';
import 'package:mahe/core/utils/widgets/common_shimmer.dart';
import 'package:mahe/features/shops/presentation/provider/shop_provider.dart';
import 'package:mahe/features/shops/presentation/widgets/area_card.dart';
import 'package:mahe/features/shops/presentation/widgets/common_shop_card.dart';
import 'package:mahe/features/shops/presentation/widgets/common_text_fields.dart';
import 'package:provider/provider.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshData();
    });
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        context.read<ShopProvider>().loadMore();
      }
    });
  }

  Future<void> refreshData() async {
    await Future.wait([
      context.read<ShopProvider>().getAreas(),
      context.read<ShopProvider>().getShops(),
    ]);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2EE),

      body: Consumer<ShopProvider>(
        builder: (context, provider, _) {
          return RefreshIndicator(
            onRefresh: () async {
              await refreshData();
            },

            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),

              children: [
                const SizedBox(height: 40),

                CommonTextField(
                  onTap: () {
                    context.pushNamed(RouteConstants.shopCategories);
                  },
                  hintText: 'Select Business Category',
                  prefixIcon: LucideIcons.filter,
                ),

                const SizedBox(height: 20),

                // Areas
                SizedBox(
                  height: 50,
                  child: provider.isLoading && provider.areas.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.areas.length + 1,
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return AreaCard(
                                title: "All",
                                isSelected:
                                    context
                                        .watch<ShopProvider>()
                                        .selectedAreaId ==
                                    null,
                                onTap: () {
                                  context.read<ShopProvider>().getShops();
                                },
                              );
                            }
                            final area = provider.areas[index - 1];
                            return AreaCard(
                              title: area['name'],
                              isSelected: provider.selectedAreaId == area['id'],
                              onTap: () {
                                context
                                    .read<ShopProvider>()
                                    .getShopFilteredByArea(areaId: area['id']);
                              },
                            );
                          },
                        ),
                ),

                // Shops List
                if (provider.isLoading && provider.shops.isEmpty)
                  const CommonShimmer(width: 160, height: 14)
                else if (provider.shops.isEmpty)
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Center(
                      child: CommonEmptyCard(
                        title: "No shops available",
                        icon: LucideIcons.inbox,
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.shops.length,
                    itemBuilder: (context, index) {
                      final shop = provider.shops[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: CommonShopCard(
                          shopId: shop.id,
                          shopName: shop.shopName ?? "",
                          hours:
                              "${shop.openingTime ?? ''} - ${shop.closingTime ?? ''}",
                          imageUrl: '${BaseUrls.media}/shop/${shop.image}',
                          onTap: () {
                            context.pushNamed(
                              RouteConstants.shopDetailScreen,
                              extra: shop.id,
                            );
                          },
                          onView: () {
                            context.pushNamed(
                              RouteConstants.shopDetailScreen,
                              extra: shop.id,
                            );
                          },
                          onCall: () {},
                        ),
                      );
                    },
                  ),
                if (provider.isLoading && provider.shops.isNotEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  ),

                if (!provider.hasMore && provider.shops.isNotEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: Text("No more shops")),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
