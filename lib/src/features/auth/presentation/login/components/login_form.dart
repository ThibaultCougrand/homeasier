import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class LoginForm extends ConsumerWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);

    return Form(
      child: Column(
        children: [
          gapH16,
          AuthTextField(
            placeholder: 'Adresse Email'.hardcoded,
            primaryColor: AppColors.login,
          ),
          gapH16,
          AuthTextField(
            placeholder: 'Mot de passe'.hardcoded,
            primaryColor: AppColors.login,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: AuthTextButton(
              onPressed: () =>
                  router.pushNamed(context, AppRoute.password.name),
              color: AppColors.login,
              text: 'Mot de passe oublié ?'.hardcoded,
            ),
          ),
          AuthButton(
            onPressed: () {},
            text: 'Envoyer'.hardcoded,
            primaryColor: AppColors.login,
          ),
          gapH8,
          const Divider(),
          gapH8,
          AuthButton(
            onPressed: () {},
            text: 'Google'.hardcoded,
            primaryColor: AppColors.login,
            isColorReverse: true,
            icon: FontAwesome5.google,
          ),
          gapH16
        ],
      ),
    );
  }
}
