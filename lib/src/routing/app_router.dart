import 'package:go_router/go_router.dart';
import 'package:homeasier/src/features/auth/presentation/login/login_page.dart';
import 'package:homeasier/src/features/auth/presentation/register/register_page.dart';
import 'package:homeasier/src/features/home/presentation/home_page.dart';
import 'package:homeasier/src/features/shopping/presentation/home/shopping_home_page.dart';
import 'package:homeasier/src/routing/not_found_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

enum AppRoute {
  login,
  register,
  home,
  shopping,
}

@Riverpod(keepAlive: true)
GoRouter goRouter(GoRouterRef ref) {
  //final authRepository = ref.watch(authRepositoryProvider);
  return GoRouter(
    initialLocation: '/login',
    debugLogDiagnostics: false,
    /*redirect: (context, state) {
      final isLoggedIn = authRepository.currentUser != null;
      final path = state.uri.path;
      if (isLoggedIn) {
        if (path == '/signIn') {
          return '/';
        }
      } else {
        if (path == '/account' || path == '/orders') {
          return '/';
        }
      }
      return null;
    },*/
    //refreshListenable: GoRouterRefreshStream(authRepository.authStateChanges()),
    routes: [
      GoRoute(
          path: '/login',
          name: AppRoute.login.name,
          builder: (context, state) => const LoginPage(),
          routes: [
            GoRoute(
              path: 'register',
              name: AppRoute.register.name,
              builder: (context, state) => const RegisterPage(),
            ),
          ]),
      GoRoute(
        path: '/',
        name: AppRoute.home.name,
        builder: (context, state) => const HomePage(),
        routes: [
          GoRoute(
            path: 'shopping',
            name: AppRoute.shopping.name,
            builder: (context, state) => const ShoppingHomePage(),
            routes: const [],
          )
        ],
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}
