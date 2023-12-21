import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
import 'package:homeasier/src/features/home/presentation/components/home_grid.dart';
import 'package:homeasier/src/features/home/presentation/components/home_post_it_container.dart';
import 'package:homeasier/src/features/home/presentation/components/home_slider.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_burger.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/widgets/image_header.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(postItListProvider);
    ref.listen(
      homeControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.home),
    );

    final router = ref.read(routerProvider);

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
            final double headerwidth = constraints.maxWidth;
            final double postItHeigh =
                headerHeight - 16 >= 220 ? headerHeight - 16 : 220;
            final postItWidth = headerwidth - 36;

            return SizedBox(
              height: constraints.maxHeight,
              child: Stack(
                children: [
                  const Positioned(
                    top: 20,
                    left: 20,
                    child: HomeBurger(),
                  ),
                  const HomeSlider(),
                  Positioned(
                    top: 16,
                    right: 20,
                    child: HomePostItContainer(
                      openH: postItHeigh,
                      openW: postItWidth,
                    ),
                  ),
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
