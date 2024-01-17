import 'package:flutter/widgets.dart';
import 'package:homeasier/src/infrastructure/router/go_router/my_go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_router.g.dart';

/// Liste des routes
enum AppRoute {
  login,
  register,
  password,
  googleUsername,
  home,
  shopping,
  shoppingList,
  calendar,
  task,
  recipe,
  budget,
  birthday,
  contact,
  friends,
}

/// Abstraction du router
abstract class IRouter {
  RouterConfig<Object> getRouter();
  void goNamed(BuildContext context, String name);
  void goNamedWithParams(
      BuildContext context, String name, Map<String, String> params);
  void pushNamed(BuildContext context, String name);
  void pop(BuildContext context);
}

@Riverpod(keepAlive: true)
IRouter router(RouterRef ref) {
  return MyGoRouter(ref);
}
