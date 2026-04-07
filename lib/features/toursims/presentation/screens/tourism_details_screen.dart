import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';
import 'package:mahe/core/utils/widgets/common_description_card.dart';
import 'package:mahe/features/shops/presentation/widgets/common_detail_card.dart';
import 'package:mahe/features/toursims/presentation/provider/tourism_provider.dart';
import 'package:provider/provider.dart';

class TourismDetailsScreen extends StatefulWidget {
  final int id;
  const TourismDetailsScreen({super.key, required this.id});

  @override
  State<TourismDetailsScreen> createState() => _TourismDetailsScreenState();
}

class _TourismDetailsScreenState extends State<TourismDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TourismProvider>().getTourismDetails(id: widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F2EE),
      body: Consumer<TourismProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (provider.tourismDetails.id == null) {
            return Center(child: Text("No Data Found"));
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(height: 40),
                  Stack(
                    children: [
                      Hero(
                        tag: "shop_${provider.tourismDetails.id}",
                        child: Container(
                          width: double.infinity,
                          height: 250,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                '${BaseUrls.media}/tourism/${provider.tourismDetails.images![0].image}',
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
                    children: [
                      Expanded(
                        // 🔥 makes both buttons responsive
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFFD97706),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(LucideIcons.phone, size: 18),
                              SizedBox(width: 5),
                              Flexible(
                                // 🔥 instead of Expanded
                                child: Text(
                                  provider.tourismDetails.phone ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14, // 🔥 slightly smaller for fit
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFFD97706),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(LucideIcons.mapPin, size: 18),
                              SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  provider.tourismDetails.location ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CommonDescriptionCard(
                    description: provider.tourismDetails.description ?? "",
                  ),
                  SizedBox(height: 10),
                  CommonDetailCard(
                    name: provider.tourismDetails.location ?? "",
                    icon: LucideIcons.mapPin,
                  ),
                  SizedBox(height: 10),
                  CommonDetailCard(
                    name: provider.tourismDetails.phone ?? "",
                    icon: LucideIcons.phone,
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: provider.tourismDetails.images?.length ?? 0,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final images =
                          provider.tourismDetails.images?[index].image;
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              "${BaseUrls.media}/tourism/$images",
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
