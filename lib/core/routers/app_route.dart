import 'package:educational_auth_app/core/routers/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/models/user_model.dart';
import '../../features/auth/presentation/views/login_page.dart';
import '../../features/auth/presentation/views/splash_home_page.dart';
import '../../features/home/presentation/pages/home_page.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: RouteNames.splash,
      builder: (context, state) => const SplashHomePage(),
    ),
    GoRoute(
      path: '/${RouteNames.login}',
      name: RouteNames.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/${RouteNames.home}',
      name: RouteNames.home,
      builder: (context, state) {
        final user = state.extra as UserModel?;
        return HomePage(user: user!);
      },
    ),
  ],
);
