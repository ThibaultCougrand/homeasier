import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Image.asset(
                'assets/images/login_header.png',
                alignment: Alignment.bottomCenter,
              ),
              gapH16,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: SingleChildScrollView(
                  child: Form(
                    child: Column(
                      children: [
                        Text(
                          'Accedez à votre'.hardcoded,
                          style: GoogleFonts.nunito(fontSize: 27),
                        ),
                        Text(
                          'Espace'.hardcoded,
                          style: GoogleFonts.nunito(
                              color: AppColors.login, fontSize: 32),
                        ),
                        gapH20,
                        AuthTextField(
                          placeholder: 'Adresse Email'.hardcoded,
                          primaryColor: AppColors.login,
                        ),
                        gapH20,
                        AuthTextField(
                          placeholder: 'Mot de passe'.hardcoded,
                          primaryColor: AppColors.login,
                        ),
                        gapH20,
                        AuthButton(
                          text: 'Envoyer'.hardcoded,
                          primaryColor: AppColors.login,
                        ),
                        gapH12,
                        const Divider(),
                        gapH12,
                        AuthButton(
                          text: 'Google'.hardcoded,
                          primaryColor: AppColors.login,
                          isColorReverse: true,
                          icon: FontAwesome5.google,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(child: Container()),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(foregroundColor: AppColors.login),
                child: Text(
                  '''Pas encore de compte ?
Cliquez ici'''
                      .hardcoded,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.login, fontSize: 16),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
