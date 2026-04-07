import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/routes/router_constants.dart';
import 'package:mahe/features/classifieds/presentation/widgets/common_category_card.dart';

class CollectiveScreen extends StatelessWidget {
  const CollectiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {
        "label": "Doctors Details",
        "icon": LucideIcons.user,
        "color": Colors.red,
      },
      {"label": "Bus Time", "icon": LucideIcons.bus, "color": Colors.orange},
      {"label": "Hospital", "icon": LucideIcons.heart, "color": Colors.red},
      {
        "label": "Emergency Numbers",
        "icon": LucideIcons.phone,
        "color": Colors.blue,
      },
      {"label": "Local Workers", "icon": LucideIcons.user, "color": Colors.red},
      {"label": "Taxi Details", "icon": LucideIcons.car, "color": Colors.blue},
    ];
    return Scaffold(
      backgroundColor: Color(0xFFF5F2EE),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 50),
          Text(
            "Collectives",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          CommonCategoryCard(
            label: "Classifieds",
            icon: LucideIcons.store,
            color: Colors.orange,
            onTap: () {
              context.pushNamed(RouteConstants.classifiedScreen);
            },
          ),
          GridView.builder(
            itemCount: 5,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              return CommonCategoryCard(
                label: categories[index]["label"],
                icon: categories[index]["icon"],
                color: categories[index]["color"],
                onTap: () {},
              );
            },
          ),
        ],
      ),
    );
  }
}
