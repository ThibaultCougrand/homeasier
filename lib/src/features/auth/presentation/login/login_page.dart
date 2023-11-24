import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/login/components/login_form.dart';
import 'package:homeasier/src/features/auth/presentation/login/controllers/login_controller.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_header.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_scrollbar.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_title.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';

class LoginPage extends ConsumerWidget {
  LoginPage({super.key});

  final scrollController = ScrollController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      loginControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.login),
    );
    final router = ref.read(routerProvider);
    final state = ref.watch(loginControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double headerHeight = constraints.maxHeight / 3.2;

            return SizedBox(
              height: constraints.maxHeight,
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: AuthHeader(
                            height: headerHeight,
                            image: 'assets/images/login_header.png',
                          ),
                        ),
                        AuthScrollbar(
                          controller: scrollController,
                          color: AppColors.login,
                          child: SingleChildScrollView(
                            controller: scrollController,
                            physics: const ClampingScrollPhysics(),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSizes.p32,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: headerHeight),
                                    AuthTitle(
                                      text: 'Accedez à votre'.hardcoded,
                                      bigText: 'Espace'.hardcoded,
                                      color: AppColors.login,
                                    ),
                                    const LoginForm(),
                                  ],
                                )),
                          ),
                        ),
                      ].reversed.toList(),
                    ),
                  ),
                  AuthTextButton(
                    onPressed: () => !state.isLoading
                        ? router.pushNamed(context, AppRoute.register.name)
                        : null,
                    color: AppColors.login,
                    text: "Pas encore de compte ?\nCliquez ici".hardcoded,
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
