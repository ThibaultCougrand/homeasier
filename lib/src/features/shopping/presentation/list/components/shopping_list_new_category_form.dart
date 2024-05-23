import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_input_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_dropdown.dart';
import 'package:homeasier/src/widgets/app_text.dart';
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
  final _focusNode = FocusNode();
  late bool _switchValue;

  String get name => _nameController.text;

  Future<void> _submitForm(AsyncValue<void> state, BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      ref.read(shoppingListControllerProvider.notifier).addCategory(name);
    }
  }

  void _handleFocusChange() {
    final animationController =
        ref.read(shoppingListInputAnimationProvider.notifier);
    final animationState = ref.watch(shoppingListInputAnimationProvider);
    if (_focusNode.hasFocus && !animationState.isOpened) {
      animationController.toggleAnim();
    }
  }

  @override
  void initState() {
    _switchValue = false;
    _focusNode.addListener(_handleFocusChange);
    super.initState();
  }

  @override
  void dispose() {
    _node.dispose();
    _nameController.dispose();
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingListControllerProvider);
    final animationState = ref.watch(shoppingListInputAnimationProvider);

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(AppSizes.p12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Column(
            children: [
              if (animationState.isOpened)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSizes.p16),
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _switchValue = false;
                              });
                            },
                            child: ConstrainedBox(
                              constraints: const BoxConstraints.expand(),
                              child: const Material(
                                child: Center(
                                  child: BodyText(
                                    "Article",
                                    size: AppSizes.p16,
                                    isCenter: true,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Transform.scale(
                          scale: .9,
                          child: Switch(
                            value: _switchValue,
                            onChanged: (value) => setState(() {
                              _switchValue = value;
                            }),
                            thumbIcon: const MaterialStatePropertyAll(Icon(
                              Icons.close,
                              color: AppColors.shopping,
                            )),
                            thumbColor: const MaterialStatePropertyAll(
                                AppColors.shopping),
                            trackOutlineColor: const MaterialStatePropertyAll(
                                AppColors.shopping),
                            trackColor:
                                const MaterialStatePropertyAll(Colors.white),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _switchValue = true;
                              });
                            },
                            child: ConstrainedBox(
                              constraints: const BoxConstraints.expand(),
                              child: const Material(
                                child: Center(
                                  child: BodyText(
                                    "Catégorie",
                                    size: AppSizes.p16,
                                    isCenter: true,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              AppTextField(
                controller: _nameController,
                placeholder: "Ajouter à la liste".hardcoded,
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
                focusNode: _focusNode,
              ),
              if (animationState.isOpened)
                const Padding(
                  padding: EdgeInsets.all(AppSizes.p20),
                  child: AppDropdown(
                    value: [],
                    items: [],
                    color: AppColors.shopping,
                    onChanged: null,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
