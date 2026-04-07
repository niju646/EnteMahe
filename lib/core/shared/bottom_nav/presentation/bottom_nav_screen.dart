import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mahe/core/shared/bottom_nav/controller/bottom_navbar_controller.dart';
import 'package:mahe/core/theme/colors/app_colors.dart';
import 'package:mahe/features/collectives/presentation/screens/collective_screen.dart';
import 'package:mahe/features/home/presentation/screens/home_screen.dart';
import 'package:mahe/features/shops/presentation/screens/shop_screen.dart';
import 'package:mahe/features/toursims/presentation/screens/tourism_screen.dart';
import 'package:provider/provider.dart';

class BottomNavScreen extends StatefulWidget {
  final int index;
  const BottomNavScreen({super.key, required this.index});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  DateTime? lastPressed;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<BottomNavbarController>(
          context,
          listen: false,
        ).setIndex(widget.index);
      }
    });
  }

  @override
  void didUpdateWidget(covariant BottomNavScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Provider.of<BottomNavbarController>(
            context,
            listen: false,
          ).setIndex(widget.index);
        }
      });
    }
  }

  // Define pages for each user type
  List<Widget> _getPages() {
    return [
      const HomeScreen(),
      const ShopScreen(),
      const TourismScreen(),
      const CollectiveScreen(),
    ];
  }

  // Define BottomNavigationBarItems for each user type
  List<BottomNavigationBarItem> _getBottomNavItems() {
    return [
      _bottomNavItem(icon: LucideIcons.home, label: 'Schools'),
      _bottomNavItem(icon: LucideIcons.shoppingBag, label: 'Shops'),
      _bottomNavItem(icon: LucideIcons.mapPin, label: 'Tourism'),
      _bottomNavItem(icon: LucideIcons.heartHandshake, label: 'Collectives'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final bottomNavProvider = Provider.of<BottomNavbarController>(context);
    final int currentIndex = bottomNavProvider.currentIndex;
    final pages = _getPages();
    final navItems = _getBottomNavItems();
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: SizedBox(
        height: 70,
        child: BottomNavigationBar(
          backgroundColor: AppColors.white,
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,
          selectedItemColor: Colors.black,
          unselectedItemColor: Color(0xFF848484),
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          onTap: (index) {
            bottomNavProvider.setIndex(index);
          },
          items: navItems,
        ),
      ),
      // ),
    );
  }

  BottomNavigationBarItem _bottomNavItem({
    required IconData icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Icon(icon, size: 24),
      activeIcon: Icon(icon, size: 26),
      label: label,
    );
  }
}
