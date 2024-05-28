// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';
import 'package:homeasier/src/widgets/app_yes_no_dialog.dart';

class ShoppingListUpdateCategoryForm extends ConsumerStatefulWidget {
  const ShoppingListUpdateCategoryForm({super.key, required this.category});

  final ProductCategory category;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListUpdateCategoryFormState();
}

class _ShoppingListUpdateCategoryFormState
    extends ConsumerState<ShoppingListUpdateCategoryForm> {

  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();

  //-------------------------------------------------------------------
  // Getters
  //-------------------------------------------------------------------

  String get name => _nameController.text;
  String get note => _noteController.text;

  //-------------------------------------------------------------------
  // Fonctions
  //-------------------------------------------------------------------

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final result = await ref
          .read(shoppingListControllerProvider.notifier)
          .updateCategory(name, note, widget.category);
      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  Future<void> _deleteItem() async {
    bool result = true;
    final bool? confirmation = await showDialog<bool>(
      context: context,
      builder: (context) => AppYesNoDialog(
        title: "Attention".hardcoded,
        text:
            "Êtes-vous sûr de vouloir supprimer cette catégorie ?\n\nTous les articles associés à cette catégorie seront associés à une catégorie \"${ProductCategory.otherCategoryName}\""
                .hardcoded,
      ),
    );
    if (confirmation != null && confirmation) {
      result = await ref
          .read(shoppingListControllerProvider.notifier)
          .deleteCategory(widget.category);

      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  //-------------------------------------------------------------------
  // Overrides
  //-------------------------------------------------------------------

  @override
  void initState() {
    _nameController.text = widget.category.name;
    _noteController.text = widget.category.note ?? "";
    super.initState();
  }

  @override
  void dispose() {
    _node.dispose();
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  //-------------------------------------------------------------------
  // Build
  //-------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {

    //-------------------------------------------------------------------
    // Variables de build
    //-------------------------------------------------------------------
    
    final state = ref.watch(shoppingListControllerProvider);
    final bool isUpdatable =
        (widget.category.name != name && name.isNotEmpty) ||
            (widget.category.note ?? "") != note;

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Column(
          children: [

            //-------------------------------------------------------------------
            // Header
            //-------------------------------------------------------------------

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                //-------------------------------------------------------------------
                // Bouton suppression
                //-------------------------------------------------------------------

                IconButton(
                  onPressed: () => !state.isLoading ? _deleteItem() : null,
                  iconSize: 35,
                  icon: const Icon(
                    Icons.delete_rounded,
                    color: AppColors.shopping,
                  ),
                ),

                //-------------------------------------------------------------------
                // Bouton validation
                //-------------------------------------------------------------------

                if (isUpdatable)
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

            //-------------------------------------------------------------------
            // Input nom
            //-------------------------------------------------------------------

            AppTextField(
              controller: _nameController,
              placeholder: "Nom de la catégorie".hardcoded,
              primaryColor: AppColors.shopping,
              validator: (value) => NameValidator().validate(value),
              onChanged: (value) => setState(() {}),
              isLoading: state.isLoading,
            ),
            gapH16,

            //-------------------------------------------------------------------
            // Input notes
            //-------------------------------------------------------------------

            AppTextField(
              controller: _noteController,
              placeholder: "Notes...".hardcoded,
              primaryColor: AppColors.shopping,
              isLongText: true,
              onChanged: (value) => setState(() {}),
              isLoading: state.isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
