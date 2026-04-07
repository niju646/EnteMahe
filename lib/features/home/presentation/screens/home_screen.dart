import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/routes/router_constants.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';
import 'package:mahe/features/home/presentation/provider/home_provider.dart';
import 'package:mahe/features/home/presentation/widgets/category_container.dart';
import 'package:mahe/features/home/presentation/widgets/common_row_container.dart';
import 'package:mahe/features/home/presentation/widgets/common_store_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeProvider>(
        context,
        listen: false,
      ).getBanner(type1: 'type1');
      context.read<HomeProvider>().getStores();
      context.read<HomeProvider>().getClassifieds();
      context.read<HomeProvider>().getTourism();
      context.read<HomeProvider>().getVehicles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F2EE),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Image.asset("assets/logo.png", width: 100, height: 100),
            ),
            SizedBox(height: 20),
            Consumer<HomeProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (provider.banners.isEmpty) {
                  return const Center(
                    child: Text(
                      "No banners available",
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }
                return CarouselSlider.builder(
                  options: CarouselOptions(
                    height: 200,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  itemCount: provider.banners.length,
                  itemBuilder: (context, index, realIndex) {
                    final banner = provider.banners[index];
                    final image = banner['banner_image_large'];
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: NetworkImage(
                            '${BaseUrls.media}/banner/$image',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CategoryContainer(
                        onTap: () {
                          context.pushNamed(
                            RouteConstants.bottomNavScreen,
                            extra: 1,
                          );
                        },
                        borderColor: Colors.deepPurple,
                        shadowColor: Colors.deepPurple.withValues(alpha: 0.5),
                        widget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.shoppingBag,
                              size: 30,
                              color: Colors.black,
                            ),
                            Text(
                              "Shops",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CategoryContainer(
                        onTap: () {
                          context.pushNamed(
                            RouteConstants.bottomNavScreen,
                            extra: 2,
                          );
                        },
                        borderColor: Colors.red,
                        shadowColor: Colors.red.withValues(alpha: 0.5),
                        widget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              LucideIcons.mapPin,
                              size: 30,
                              color: Colors.black,
                            ),
                            Text(
                              "Tourism",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CategoryContainer(
                        onTap: () {
                          context.pushNamed(
                            RouteConstants.bottomNavScreen,
                            extra: 3,
                          );
                        },
                        borderColor: Colors.green,
                        shadowColor: Colors.green.withValues(alpha: 0.5),
                        widget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.heartHandshake,
                              size: 30,
                              color: Colors.black,
                            ),
                            Text(
                              "Collectives",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SectionHeader(
                    title: 'Stores',
                    onSeeAll: () {
                      context.pushNamed(RouteConstants.shopList);
                    },
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, _) {
                        if (provider.isLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (provider.stores.isEmpty) {
                          return Center(child: Text("No stores available"));
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.stores.length,
                          itemBuilder: (context, index) {
                            final store = provider.stores[index];
                            return CommonStoreCard(
                              onTap: () {
                                context.pushNamed(
                                  RouteConstants.shopDetailScreen,
                                  extra: store.id,
                                );
                              },
                              title: store.shopName ?? "",
                              widget: Image.network(
                                '${BaseUrls.media}/shop/${store.image}',
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  SectionHeader(title: 'Classifieds', onSeeAll: () {}),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 200,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, _) {
                        if (provider.isLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (provider.classifieds.isEmpty) {
                          return Center(
                            child: Text("No classifieds available"),
                          );
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.classifieds.length,
                          itemBuilder: (context, index) {
                            final classified = provider.classifieds[index];
                            return CommonStoreCard(
                              title: classified.itemName ?? "",
                              widget: Image.network(
                                '${BaseUrls.media}/classified/${classified.classifiedImages?[0].image}',
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  SectionHeader(title: 'Tourism', onSeeAll: () {}),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 200,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, _) {
                        if (provider.isLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (provider.tourism.isEmpty) {
                          return Center(child: Text("No tourism available"));
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.tourism.length,
                          itemBuilder: (context, index) {
                            final tourism = provider.tourism[index];
                            return CommonStoreCard(
                              title: tourism.placeName ?? "",
                              widget: Image.network(
                                '${BaseUrls.media}/tourism/${tourism.images?[0].image}',
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20),
                  SectionHeader(title: 'Taxi', onSeeAll: () {}),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 200,
                    child: Consumer<HomeProvider>(
                      builder: (context, provider, _) {
                        if (provider.isLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (provider.vehicles.isEmpty) {
                          return Center(
                            child: Text("No vehicles services available"),
                          );
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.vehicles.length,
                          itemBuilder: (context, index) {
                            final vehicle = provider.vehicles[index];
                            return CommonStoreCard(
                              title: vehicle.ownerName ?? "",
                              widget: Image.network(
                                '${BaseUrls.media}/taxi/${vehicle.image}',
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
