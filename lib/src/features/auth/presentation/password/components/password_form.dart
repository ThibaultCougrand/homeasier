import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class PasswordForm extends StatelessWidget {
  const PasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          gapH16,
          AuthTextField(
            placeholder: 'Adresse Email'.hardcoded,
            primaryColor: AppColors.password,
          ),
          gapH16,
          AuthButton(
            onPressed: () {},
            text: 'Envoyer'.hardcoded,
            primaryColor: AppColors.password,
          ),
          gapH16
        ],
      ),
    );
  }
}
