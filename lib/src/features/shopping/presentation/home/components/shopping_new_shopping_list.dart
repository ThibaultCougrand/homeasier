import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/presentation/home/controllers/shopping_home_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/validators/app_formatter.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';
import 'package:homeasier/src/widgets/app_dropdown.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingNewShoppingList extends ConsumerStatefulWidget {
  const ShoppingNewShoppingList({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingNewShoppingListState();
}

class _ShoppingNewShoppingListState
    extends ConsumerState<ShoppingNewShoppingList> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  String get name => _nameController.text;

  Future<void> _submitForm(AsyncValue<void> state) async {
    if (_formKey.currentState!.validate()) {
      final result = await ref
          .read(shoppingHomeControllerProvider.notifier)
          .addShoppingList(name);
      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingHomeControllerProvider);
    ref.listen(
      shoppingHomeControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.shopping),
    );

    return Form(
      key: _formKey,
      child: AppDialog(
        children: [
          AppTextField(
            controller: _nameController,
            placeholder: "Nom de la liste".hardcoded,
            primaryColor: AppColors.shopping,
            validator: (value) => NameValidator().validate(value),
            inputFormatters: [
              ValidatorInputFormatter(validator: SpaceEscapeValidator())
            ],
            isLoading: state.isLoading,
          ),
          gapH16,
          AppDropdown(
            value: "Aucun modèle",
            items: const [
              DropdownMenuItem(
                value: "Aucun modèle",
                child: Text("Aucun modèle"),
              ),
            ],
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
            onPressed: () => !state.isLoading ? _submitForm(state) : null,
            text: "Créer la liste".hardcoded,
            icon: Icons.check_rounded,
            primaryColor: AppColors.shopping,
            isLoading: state.isLoading,
          ),
        ],
      ),
    );
  }
}
