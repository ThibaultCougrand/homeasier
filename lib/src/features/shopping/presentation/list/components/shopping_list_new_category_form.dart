import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingListCategoryForm extends ConsumerStatefulWidget {
  const ShoppingListCategoryForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListCategoryFormState();
}

class _ShoppingListCategoryFormState
    extends ConsumerState<ShoppingListCategoryForm> {
  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();

  String get name => _nameController.text;

  Future<void> _submitForm(AsyncValue<void> state, BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      ref.read(shoppingListControllerProvider.notifier).addCategory(name);
    }
  }

  @override
  void dispose() {
    _node.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingListControllerProvider);

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.p12),
          child: AppTextField(
            controller: _nameController,
            placeholder: "Nouvelle catégorie".hardcoded,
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
          ),
        ),
      ),
    );
  }
}
