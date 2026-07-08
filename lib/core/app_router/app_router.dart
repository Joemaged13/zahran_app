
import 'package:go_router/go_router.dart';

import '../../features/common/login_create_account/login_page.dart';
import '../../features/common/main/bott_nav_bar/bottom_nav_bar.dart';
import '../../features/common/splash_view/splash_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/Login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/bottomNavBar',
      builder: (context, state) => const BottomNavBar(),
    ),



  ],
);