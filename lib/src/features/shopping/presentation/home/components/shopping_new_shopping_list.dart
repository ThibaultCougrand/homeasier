import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';
import 'package:homeasier/src/widgets/app_dropdown.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingNewShoppingList extends StatelessWidget {
  const ShoppingNewShoppingList({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      children: [
        AppTextField(
          placeholder: "Nom de la liste".hardcoded,
          primaryColor: AppColors.shopping,
        ),
        gapH16,
        AppDropdown(
          value: "test",
          items: const [DropdownMenuItem(value: "test", child: Text("test"))],
          color: AppColors.shopping,
          onChanged: (p0) {},
        ),
        gapH16,
        AppRoundedButton(
          onPressed: () {},
          text: "Partage".hardcoded,
          icon: Icons.group_rounded,
          primaryColor: AppColors.shopping,
        ),
        gapH16,
        AppRoundedButton(
          onPressed: () {},
          text: "Créer la liste".hardcoded,
          icon: Icons.check_rounded,
          primaryColor: AppColors.shopping,
        ),
      ],
    );
  }
}
