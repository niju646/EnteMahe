import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';
import 'package:mahe/core/utils/widgets/common_description_card.dart';
import 'package:mahe/features/shops/presentation/provider/shop_provider.dart';
import 'package:mahe/features/shops/presentation/widgets/common_detail_card.dart';
import 'package:mahe/features/shops/presentation/widgets/product_card.dart';
import 'package:provider/provider.dart';

class ShopDetailsScreen extends StatefulWidget {
  final int id;
  const ShopDetailsScreen({super.key, required this.id});

  @override
  State<ShopDetailsScreen> createState() => _ShopDetailsScreenState();
}

class _ShopDetailsScreenState extends State<ShopDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShopProvider>().getShopDetails(id: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2EE),
      body: Consumer<ShopProvider>(
        builder: (context, provider, _) {
          if (provider.isDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final shop = provider.shopDetail;

          if (shop == null) {
            return const Center(child: Text("No Data"));
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(height: 40),

                  SizedBox(height: 20),
                  Stack(
                    children: [
                      Hero(
                        tag: "shop_${shop.id}",
                        child: Container(
                          width: double.infinity,
                          height: 250,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                '${BaseUrls.media}/shop/${provider.shopDetail?.image}',
                              ),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        left: 15,
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              context.pop();
                            },
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.network(
                            "${BaseUrls.media}/shop/icon/${provider.shopDetail?.icon}",
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.person),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          provider.shopDetail?.shopName ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      // Time Icon
                      Icon(
                        Icons.access_time,
                        size: 18,
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(width: 6),

                      // Time Text
                      Text(
                        '${provider.shopDetail?.openingTime}'
                        '-'
                        '${provider.shopDetail?.closingTime}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Calendar Icon
                      Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(width: 6),

                      // Days Text
                      Text(
                        "Mon-Sat",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  CommonDescriptionCard(
                    description: provider.shopDetail?.description ?? "",
                  ),
                  SizedBox(height: 10),
                  CommonDetailCard(
                    icon: CupertinoIcons.location,
                    name: provider.shopDetail?.location ?? "",
                  ),

                  SizedBox(height: 10),
                  CommonDetailCard(
                    icon: LucideIcons.phone,
                    name: provider.shopDetail?.phone ?? "",
                  ),
                  SizedBox(height: 10),
                  CommonDetailCard(
                    icon: LucideIcons.mail,
                    name: provider.shopDetail?.email ?? "",
                  ),
                  // SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.shopDetail?.products?.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.82,
                        ),
                    itemBuilder: (context, index) {
                      final product = provider.shopDetail?.products?[index];
                      return ProductCard(
                        imageUrl: product?.image,
                        productName: product?.productName,
                        offerPercentage: product?.offerPercentage,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
