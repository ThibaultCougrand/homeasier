import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          gapH16,
          AuthTextField(
            placeholder: 'Pseudo'.hardcoded,
            primaryColor: AppColors.register,
          ),
          gapH16,
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              "Votre pseudo sera visible par les autres utilisateurs",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.register,
              ),
            ),
          ),
          gapH16,
          AuthTextField(
            placeholder: 'Adresse Email'.hardcoded,
            primaryColor: AppColors.register,
          ),
          gapH16,
          AuthTextField(
            placeholder: 'Mot de passe'.hardcoded,
            primaryColor: AppColors.register,
          ),
          gapH16,
          AuthButton(
            text: 'Envoyer'.hardcoded,
            primaryColor: AppColors.register,
          ),
          gapH16
        ],
      ),
    );
  }
}
