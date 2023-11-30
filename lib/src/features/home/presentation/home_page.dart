import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_slider_animation.dart';
import 'package:homeasier/src/features/home/presentation/components/home_grid.dart';
import 'package:homeasier/src/features/home/presentation/components/home_slider.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/widgets/image_header.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final animationController = ref.watch(homeSliderAnimationProvider.notifier);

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
                    top: 20,
                    left: 20,
                    child: FloatingActionButton.small(
                      splashColor: AppColors.home.withOpacity(0.3),
                      backgroundColor: Colors.white,
                      child: const Icon(
                        Icons.menu_rounded,
                        color: AppColors.home,
                      ),
                      onPressed: () => animationController.toggleSlider(),
                    ),
                  ),
                  const HomeSlider(),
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
                    child: const HomeGrid(),
                  ),
                ].reversed.toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}
