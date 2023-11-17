import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/data/auth_repository.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final controller = ref.read(homeControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: AppSizes.p12,
          mainAxisSpacing: AppSizes.p12,
          padding: const EdgeInsets.all(AppSizes.p12),
          childAspectRatio: 1.5,
          children: [
            HomeButton(
              title: 'Listes de courses'.hardcoded,
              onPressed: () =>
                  //router.pushNamed(context, AppRoute.shopping.name),
                  print(ref.read(authRepositoryProvider).getUser()),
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
