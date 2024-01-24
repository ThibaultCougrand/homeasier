import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';

class AppYesNoDialog extends StatelessWidget {
  const AppYesNoDialog({super.key, required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: title,
      subTitle: text,
      actionButtonText: "oui".hardcoded,
      actionButtonColor: AppColors.shopping,
      cancelButtonText: "non".hardcoded,
      cancelButtonColor: AppColors.shopping,
      cancelButtonReverseColor: true,
    );
  }
}
