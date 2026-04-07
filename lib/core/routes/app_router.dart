import 'package:go_router/go_router.dart';
import 'package:mahe/core/routes/modules/common_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [...commonRoutes],
);
