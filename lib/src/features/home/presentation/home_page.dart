import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    final user = ref.watch(userProvider);

    actionAfterBuild((_) {
      if (ref.read(isFirstGoogleLoginProvider)) {
        router.goNamed(context, AppRoute.googleUsername.name);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: AppSizes.p12,
          mainAxisSpacing: AppSizes.p12,
          padding: const EdgeInsets.all(AppSizes.p12),
          childAspectRatio: 1.5,
          children: [
            Text(user.whenOrNull(data: (value) => value?.username) ?? 'nop'),
            HomeButton(
              title: 'test username'.hardcoded,
              onPressed: () =>
                  router.pushNamed(context, AppRoute.googleUsername.name),
              color: AppColors.register,
            ),
            HomeButton(
              title: 'Listes de courses'.hardcoded,
              onPressed: () =>
                  router.pushNamed(context, AppRoute.shopping.name),
              color: AppColors.shopping,
            ),
            HomeButton(
                title: 'Déconnexion'.hardcoded,
                onPressed: () => controller.signOut(),
                color: AppColors.login)
          ],
        ),
      ),
    );
  }
}
