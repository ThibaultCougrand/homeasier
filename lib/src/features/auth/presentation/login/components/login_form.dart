import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Text(
            'Accedez à votre'.hardcoded,
            style: GoogleFonts.nunito(fontSize: AppSizes.p24),
          ),
          Text(
            'Espace'.hardcoded,
            style: GoogleFonts.nunito(
                color: AppColors.login, fontSize: AppSizes.p32),
          ),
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
              onPressed: null,
              color: AppColors.login,
              text: 'Mot de passe oublié ?'.hardcoded,
            ),
          ),
          AuthButton(
            text: 'Envoyer'.hardcoded,
            primaryColor: AppColors.login,
          ),
          gapH8,
          const Divider(),
          gapH8,
          AuthButton(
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
