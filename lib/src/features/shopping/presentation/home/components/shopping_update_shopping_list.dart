import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/controllers/shopping_home_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingUpdateShoppingList extends ConsumerStatefulWidget {
  const ShoppingUpdateShoppingList({super.key, required this.shoppingList});

  final ShoppingList shoppingList;

  @override
  ConsumerState<ShoppingUpdateShoppingList> createState() =>
      _ShoppingUpdateShoppingListState();
}

class _ShoppingUpdateShoppingListState
    extends ConsumerState<ShoppingUpdateShoppingList> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  String get name => _nameController.text;

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final result = await ref
          .read(shoppingHomeControllerProvider.notifier)
          .updateShoppingListName(name, widget.shoppingList);
      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  Future<void> _deleteItem() async {
    bool result = true;
    final bool? confirmation = await showDialog<bool>(
      context: context,
      builder: (context) => const ShoppingDeleteConfirmation(),
    );
    if (confirmation != null && confirmation) {
      result = await ref
          .read(shoppingHomeControllerProvider.notifier)
          .deleteShoppingList(widget.shoppingList);

      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  @override
  void initState() {
    _nameController.text = widget.shoppingList.name;
    super.initState();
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
        padding:
            const EdgeInsets.only(top: 10, left: 30, right: 30, bottom: 30),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => !state.isLoading ? _deleteItem() : null,
                iconSize: 35,
                icon: const Icon(
                  Icons.delete_rounded,
                  color: AppColors.shopping,
                ),
              ),
              if (widget.shoppingList.name != name && name.isNotEmpty)
                IconButton(
                  onPressed: () => !state.isLoading ? _submitForm() : null,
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
            controller: _nameController,
            placeholder: "Nom de la liste".hardcoded,
            primaryColor: AppColors.shopping,
            validator: (value) => NameValidator().validate(value),
            onChanged: (value) => setState(() {}),
            isLoading: state.isLoading,
          ),
          gapH16,
          AppRoundedButton(
            onPressed: () {},
            text: "Partage".hardcoded,
            icon: Icons.group_rounded,
            primaryColor: AppColors.shopping,
          ),
        ],
      ),
    );
  }
}

class ShoppingDeleteConfirmation extends StatelessWidget {
  const ShoppingDeleteConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: "Attention".hardcoded,
      subTitle: "Êtes-vous sûr de vouloir supprimer cette liste ?".hardcoded,
      actionButtonText: "oui".hardcoded,
      actionButtonColor: AppColors.shopping,
      cancelButtonText: "non".hardcoded,
      cancelButtonColor: AppColors.shopping,
      cancelButtonReverseColor: true,
    );
  }
}
