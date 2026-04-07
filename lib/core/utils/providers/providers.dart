import 'package:mahe/core/shared/bottom_nav/controller/bottom_navbar_controller.dart';
import 'package:mahe/features/classifieds/presentation/provider/classified_provider.dart';
import 'package:mahe/features/home/presentation/provider/home_provider.dart';
import 'package:mahe/features/shops/presentation/provider/shop_provider.dart';
import 'package:mahe/features/toursims/presentation/provider/tourism_provider.dart';
import 'package:provider/provider.dart';

getProviders() {
  return [
    ChangeNotifierProvider(create: (_) => BottomNavbarController()),
    ChangeNotifierProvider(create: (_) => HomeProvider()),
    ChangeNotifierProvider(create: (_) => ShopProvider()),
    ChangeNotifierProvider(create: (_) => TourismProvider()),
    ChangeNotifierProvider(create: (_) => ClassifiedProvider()),
  ];
}
