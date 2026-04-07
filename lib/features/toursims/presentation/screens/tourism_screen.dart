import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mahe/core/routes/router_constants.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';
import 'package:mahe/core/utils/widgets/common_empty_card.dart';
import 'package:mahe/features/home/presentation/widgets/common_store_card.dart';
import 'package:mahe/features/shops/presentation/provider/shop_provider.dart';
import 'package:mahe/features/shops/presentation/widgets/area_card.dart';
import 'package:mahe/features/shops/presentation/widgets/common_text_fields.dart';
import 'package:mahe/features/toursims/presentation/provider/tourism_provider.dart';
import 'package:provider/provider.dart';

class TourismScreen extends StatefulWidget {
  const TourismScreen({super.key});

  @override
  State<TourismScreen> createState() => _TourismScreenState();
}

class _TourismScreenState extends State<TourismScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshData();
    });
  }

  Future<void> refreshData() async {
    await Future.wait([
      context.read<ShopProvider>().getAreas(),
      context.read<TourismProvider>().getTouristPlace(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2EE),
      body: RefreshIndicator(
        onRefresh: refreshData,
        child: Consumer<ShopProvider>(
          builder: (context, provider, _) {
            return ListView(
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: [
                const SizedBox(height: 80),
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
                                        .watch<TourismProvider>()
                                        .selectedAreaId ==
                                    null,
                                onTap: () {
                                  context
                                      .read<TourismProvider>()
                                      .getTouristPlace();
                                },
                              );
                            }

                            final area = provider.areas[index - 1];
                            return AreaCard(
                              isSelected:
                                  context
                                      .watch<TourismProvider>()
                                      .selectedAreaId ==
                                  area['id'],
                              onTap: () {
                                context
                                    .read<TourismProvider>()
                                    .getShopFilteredByArea(areaId: area['id']);
                              },
                              title: area['name'],
                            );
                          },
                        ),
                ),
                SizedBox(height: 20),
                CommonTextField(
                  hintText: "Search Places",
                  prefixIcon: Icons.search,
                ),
                Consumer<TourismProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoading && provider.tourismPlaces.isEmpty) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (provider.tourismPlaces.isEmpty) {
                      return CommonEmptyCard(title: "No Places Avaliable");
                    }
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.tourismPlaces.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.90,
                      ),
                      itemBuilder: (context, index) {
                        final place = provider.tourismPlaces[index];
                        return CommonStoreCard(
                          placeId: place.id,
                          onTap: () {
                            context.pushNamed(
                              RouteConstants.tourismDetailScreen,
                              extra: place.id,
                            );
                          },
                          widget: Hero(
                            tag: "shop_${place.id}",
                            child: Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "${BaseUrls.media}/tourism/${place.images![0].image}",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          title: place.placeName ?? "",
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: 30),
              ],
            );
          },
        ),
      ),
    );
  }
}
