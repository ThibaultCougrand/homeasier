import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/auth/presentation/login/login_page.dart';
import 'package:homeasier/src/features/auth/presentation/password/password_page.dart';
import 'package:homeasier/src/features/auth/presentation/register/google_username_page.dart';
import 'package:homeasier/src/features/auth/presentation/register/register_page.dart';
import 'package:homeasier/src/features/home/presentation/home_page.dart';
import 'package:homeasier/src/features/shopping/presentation/home/shopping_home_page.dart';
import 'package:homeasier/src/features/shopping/presentation/liste/shopping_list_page.dart';
import 'package:homeasier/src/infrastructure/router/go_router/go_router_refresh_stream.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/infrastructure/router/not_found_screen.dart';

/// Implémentation de GoRouter
class MyGoRouter implements IRouter {
  MyGoRouter(this.ref);

  final Ref ref;

  /// Obtenir le router
  @override
  RouterConfig<Object> getRouter() {
    ///* Répository de l'Auth
    final authRepository = ref.watch(authRepositoryProvider);
    return GoRouter(
      initialLocation: '/login',
      debugLogDiagnostics: false,
      redirect: (context, state) {
        final isLoggedIn = authRepository.getUser() != null;
        final path = state.uri.path;

        ///* Redirection pour utilisateur connecté
        if (isLoggedIn) {
          if (path == '/login') {
            return '/';
          }

          ///* Redirection pour utilisateur déconnecté
          /// TODO : Gestion du mode hors ligne
        } else {
          if (!path.startsWith('/login')) {
            return '/login';
          }
        }
        return null;
      },
      refreshListenable: GoRouterRefreshStream(authRepository.getAuthState()),
      routes: [
        GoRoute(
          path: '/login',
          name: AppRoute.login.name,
          builder: (context, state) => LoginPage(),
          routes: [
            GoRoute(
              path: 'register',
              name: AppRoute.register.name,
              builder: (context, state) => RegisterPage(),
            ),
            GoRoute(
              path: 'password',
              name: AppRoute.password.name,
              builder: (context, state) => PasswordPage(),
            ),
          ],
        ),
        GoRoute(
          path: '/google-username',
          name: AppRoute.googleUsername.name,
          builder: (context, state) => GoogleUsernamePage(),
        ),
        GoRoute(
          path: '/',
          name: AppRoute.home.name,
          builder: (context, state) => const HomePage(),
          routes: [
            GoRoute(
              path: 'shopping',
              name: AppRoute.shopping.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: [
                GoRoute(
                  path: 'shopping-list/:listID',
                  name: AppRoute.shoppingList.name,
                  builder: (context, state) {
                    final listID = state.pathParameters['listID']!;
                    return ShoppingListPage(
                      listID: listID,
                    );
                  },
                ),
              ],
            ),
            GoRoute(
              path: 'calendar',
              name: AppRoute.calendar.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'task',
              name: AppRoute.task.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'recipe',
              name: AppRoute.recipe.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'budget',
              name: AppRoute.budget.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'birthday',
              name: AppRoute.birthday.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'contact',
              name: AppRoute.contact.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
            GoRoute(
              path: 'friends',
              name: AppRoute.friends.name,
              builder: (context, state) => const ShoppingHomePage(),
              routes: const [],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const NotFoundScreen(),
    );
  }

  @override
  void goNamed(BuildContext context, String name) {
    context.goNamed(name);
  }

  @override
  void goNamedWithParams(
    BuildContext context,
    String name,
    Map<String, String> params,
  ) {
    context.goNamed(name, pathParameters: params);
  }

  @override
  void pushNamed(BuildContext context, String name) {
    context.pushNamed(name);
  }

  @override
  void pop(BuildContext context) {
    context.pop();
  }
}
