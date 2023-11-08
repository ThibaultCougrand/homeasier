import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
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
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                                maxHeight: constraints.maxHeight / 3),
                            child: Image.asset(
                              'assets/images/login_header.png',
                              alignment: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        RawScrollbar(
                          thumbColor: AppColors.login,
                          radius: const Radius.circular(15), 
                          trackColor: AppColors.loginTrans,
                          trackRadius: const Radius.circular(15),
                          trackBorderColor: Colors.transparent,
                          trackVisibility: true,
                          interactive: true,
                          thickness: 12,
                          thumbVisibility: true,
                          controller: scrollController,
                          child: SingleChildScrollView(
                            controller: scrollController,
                            physics: const ClampingScrollPhysics(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.p32,
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: constraints.maxHeight / 3),
                                  Text(
                                    'Accedez à votre'.hardcoded,
                                    style: GoogleFonts.nunito(
                                        fontSize: AppSizes.p24),
                                  ),
                                  Text(
                                    'Espace'.hardcoded,
                                    style: GoogleFonts.nunito(
                                        color: AppColors.login,
                                        fontSize: AppSizes.p32),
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
                                  gapH16,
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
                            ),
                          ),
                        ),
                      ].reversed.toList(),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style:
                        TextButton.styleFrom(foregroundColor: AppColors.login),
                    child: Text(
                      "Pas encore de compte ?\nCliquez ici".hardcoded,
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: AppColors.login, fontSize: 16),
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
