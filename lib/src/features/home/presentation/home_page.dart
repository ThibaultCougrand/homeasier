import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/widgets/app_scrollbar.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/widgets/image_header.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final controller = ref.read(homeControllerProvider.notifier);

    actionAfterBuild((_) {
      if (ref.read(isFirstGoogleLoginProvider)) {
        router.goNamed(context, AppRoute.googleUsername.name);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double headerHeight = constraints.maxHeight / 3.2;

            return SizedBox(
              height: constraints.maxHeight,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: ImageHeader(
                      height: headerHeight,
                      image: 'assets/images/home_header.png',
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: headerHeight),
                    child: AppScrollbar(
                      color: AppColors.home,
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: AppSizes.p12,
                        mainAxisSpacing: AppSizes.p12,
                        padding: const EdgeInsets.all(AppSizes.p12),
                        childAspectRatio: 1.6,
                        children: [
                          HomeButton(
                            title: "Listes de\ncourses".hardcoded,
                            onPressed: () => router.pushNamed(
                                context, AppRoute.shopping.name),
                            color: AppColors.shopping,
                            icon: Icons.shopping_cart_rounded,
                          ),
                          HomeButton(
                            title: "Mes\ncallendriers".hardcoded,
                            color: AppColors.calendar,
                            icon: Icons.calendar_month_rounded,
                          ),
                          HomeButton(
                            title: "Mes\ntâches".hardcoded,
                            color: AppColors.task,
                            icon: Icons.task_alt_rounded,
                          ),
                          HomeButton(
                            title: "Mes\nrecettes".hardcoded,
                            color: AppColors.recipe,
                            icon: Icons.local_dining_rounded,
                          ),
                          HomeButton(
                            title: "Mon\nbudget".hardcoded,
                            color: AppColors.budget,
                            icon: Icons.euro_rounded,
                          ),
                          HomeButton(
                            title: "Dates\nd'anniversaires".hardcoded,
                            color: AppColors.birthday,
                            icon: Icons.cake_rounded,
                          ),
                          HomeButton(
                            title: "Mes\nContacts".hardcoded,
                            color: AppColors.contact,
                            icon: Icons.contact_page_rounded,
                          ),
                          HomeButton(
                            title: "Mes\nHomFriends".hardcoded,
                            color: AppColors.friends,
                            icon: Icons.group_rounded,
                          ),
                          HomeButton(
                            title: "Déconnexion".hardcoded,
                            onPressed: () => controller.signOut(),
                            color: AppColors.login,
                            icon: Icons.group_rounded,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
