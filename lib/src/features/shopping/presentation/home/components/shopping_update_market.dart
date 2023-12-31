import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingUpdateMarket extends StatelessWidget {
  const ShoppingUpdateMarket({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      padding: const EdgeInsets.only(top: 10, left: 40, right: 40, bottom: 40),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {},
              iconSize: 35,
              icon: const Icon(
                Icons.delete_rounded,
                color: AppColors.shopping,
              ),
            ),
            IconButton(
              onPressed: () {},
              iconSize: 35,
              icon: const Icon(
                Icons.check_rounded,
                color: AppColors.shopping,
              ),
            ),
          ],
        ),
        gapH16,
        AppTextField(
          placeholder: "Nom de la liste".hardcoded,
          primaryColor: AppColors.shopping,
        ),
        gapH16,
        AppRoundedButton(
          onPressed: () {},
          text: "Partage".hardcoded,
          icon: Icons.group_rounded,
          primaryColor: AppColors.shopping,
        ),
      ],
    );
  }
}
