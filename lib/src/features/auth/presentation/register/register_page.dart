import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/register/components/register_form.dart';
import 'package:homeasier/src/features/auth/presentation/register/controllers/register_controller.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_header.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_scrollbar.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_title.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';

class RegisterPage extends ConsumerWidget {
  RegisterPage({super.key});

  final scrollController = ScrollController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      registerControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.register),
    );
    final state = ref.watch(registerControllerProvider);
    final router = ref.read(routerProvider);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double headerHeight = constraints.maxHeight / 3.8;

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
                            image: 'assets/images/register_header.png',
                          ),
                        ),
                        AuthScrollbar(
                          controller: scrollController,
                          color: AppColors.register,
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
                                      text: 'Rejoignez nous des'.hardcoded,
                                      bigText: 'Maintenant'.hardcoded,
                                      color: AppColors.register,
                                    ),
                                    const RegisterForm(),
                                  ],
                                )),
                          ),
                        ),
                      ].reversed.toList(),
                    ),
                  ),
                  AuthTextButton(
                    onPressed: () =>
                        !state.isLoading ? router.pop(context) : null,
                    color: AppColors.register,
                    text: "Vous possédez un compte ?\nCliquez ici".hardcoded,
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
