import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingListProductForm extends ConsumerStatefulWidget {
  const ShoppingListProductForm({super.key, required this.categoryId});
  final String categoryId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListProductFormState();
}

class _ShoppingListProductFormState
    extends ConsumerState<ShoppingListProductForm> {

  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();

  //-------------------------------------------------------------------
  // Getters
  //-------------------------------------------------------------------

  String get name => _nameController.text;

  //-------------------------------------------------------------------
  // Fonctions
  //-------------------------------------------------------------------

  Future<void> _submitForm(AsyncValue<void> state, BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      ref
          .read(shoppingListControllerProvider.notifier)
          .addProduct(name, widget.categoryId);
    }
  }

  //-------------------------------------------------------------------
  // Overrides
  //-------------------------------------------------------------------

  @override
  void dispose() {
    _node.dispose();
    _nameController.dispose();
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

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,

        //-------------------------------------------------------------------
        // Input nom d'article
        //-------------------------------------------------------------------

        child: AppTextField(
          controller: _nameController,
          placeholder: "Nouvel article".hardcoded,
          primaryColor: AppColors.shopping,
          hasButton: true,
          iconButton: Icons.add_rounded,
          iconButtonColor: Colors.white,
          buttonClick: () {
            if (!state.isLoading) {
              _submitForm(state, context);
            }
          },
          isLoading: state.isLoading,
          validator: (value) => NotEmptyValidator().validate(value),
          hasError: false,
        ),
      ),
    );
  }
}
