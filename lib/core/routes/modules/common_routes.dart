import 'package:go_router/go_router.dart';
import 'package:mahe/core/routes/router_constants.dart';
import 'package:mahe/core/shared/bottom_nav/presentation/bottom_nav_screen.dart';
import 'package:mahe/features/classifieds/presentation/screens/classified_detail_screen.dart';
import 'package:mahe/features/home/presentation/screens/splash_screen.dart';
import 'package:mahe/features/shops/presentation/screens/shop_categories.dart';
import 'package:mahe/features/shops/presentation/screens/shop_details_screen.dart';
import 'package:mahe/features/shops/presentation/screens/shop_screen.dart';
import 'package:mahe/features/toursims/presentation/screens/tourism_details_screen.dart';

final List<GoRoute> commonRoutes = [
  // Splash
  GoRoute(
    path: '/',
    name: RouteConstants.splashScreen,
    builder: (context, state) => SplashScreen(),
  ),
  GoRoute(
    path: '/bottomNav',
    name: RouteConstants.bottomNavScreen,
    builder: (context, state) {
      final index = state.extra as int;
      return BottomNavScreen(index: index);
    },
  ),
  GoRoute(
    path: '/shopCategories',
    name: RouteConstants.shopCategories,
    builder: (context, state) => ShopCategories(),
  ),
  GoRoute(
    path: '/shopDetailScreen',
    name: RouteConstants.shopDetailScreen,
    builder: (context, state) {
      final id = state.extra as int;
      return ShopDetailsScreen(id: id);
    },
  ),
  GoRoute(
    path: '/shopList',
    name: RouteConstants.shopList,
    builder: (context, state) {
      return ShopScreen();
    },
  ),
  GoRoute(
    path: '/tourismDetailScreen',
    name: RouteConstants.tourismDetailScreen,
    builder: (context, state) {
      final id = state.extra as int;
      return TourismDetailsScreen(id: id);
    },
  ),
  GoRoute(
    path: '/classifiedScreen',
    name: RouteConstants.classifiedScreen,
    builder: (context, state) {
      return ClassifiedScreen();
    },
  ),
];
