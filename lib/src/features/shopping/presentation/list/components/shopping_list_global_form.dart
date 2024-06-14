import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_filters.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_input_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_ui_provider.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/validators/shopping_validator.dart';
import 'package:homeasier/src/widgets/app_dropdown.dart';
import 'package:homeasier/src/widgets/app_text.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingListGlobalForm extends ConsumerStatefulWidget {
  const ShoppingListGlobalForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListGlobalFormState();
}

class _ShoppingListGlobalFormState
    extends ConsumerState<ShoppingListGlobalForm> {
  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();
  final _focusNode = FocusNode();
  final String _defaultCategoryName = "Selectionner une catégorie";
  late bool _switchValue;
  late String _selectedCategoryId;

  //-------------------------------------------------------------------
  // getters
  //-------------------------------------------------------------------

  String get name => _nameController.text;

  //-------------------------------------------------------------------
  // Fonctions
  //-------------------------------------------------------------------

  /// Soumission du formulaire général de liste de courses
  ///
  /// Paramètres :
  /// - `state` : le state du controller de la page
  /// - `context` : Le context du widget
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> _submitForm(AsyncValue<void> state, BuildContext context) async {
    final animationController =
        ref.read(shoppingListInputAnimationProvider.notifier);

    if (_formKey.currentState!.validate()) {
      late bool result;
      if (_switchValue) {
        result = await ref
            .read(shoppingListControllerProvider.notifier)
            .addCategory(name);
      } else {
        result = await ref
            .read(shoppingListControllerProvider.notifier)
            .addProduct(name, _selectedCategoryId);
      }
      if (context.mounted && result) {
        unfocusKeyboard(context);
        _nameController.clear();
        animationController.toggleAnim();
      }
    }
  }

  /// Gestion du focus sur le champ de text pour ouvrir ou non la popup
  ///
  /// Retour :
  /// - `void`
  void _handleFocusChange() {
    final animationController =
        ref.read(shoppingListInputAnimationProvider.notifier);
    final animationState = ref.watch(shoppingListInputAnimationProvider);
    if (_focusNode.hasFocus && !animationState.isOpened) {
      animationController.toggleAnim();
    }
  }

  //-------------------------------------------------------------------
  // Overrides
  //-------------------------------------------------------------------

  @override
  void initState() {
    _switchValue = false;
    _focusNode.addListener(_handleFocusChange);
    _selectedCategoryId = ProductCategory.otherCategoryName;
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

  //-------------------------------------------------------------------
  // Build
  //-------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    //-------------------------------------------------------------------
    // Build Variables
    //-------------------------------------------------------------------

    final state = ref.watch(shoppingListControllerProvider);
    final animationState = ref.watch(shoppingListInputAnimationProvider);
    final animationController =
        ref.read(shoppingListInputAnimationProvider.notifier);
    final listId = ref.read(shoppingListOpenedIdProvider);
    final categories =
        ref.watch(shoppingListUIProvider(listId)).value!.categories;

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: AnimatedContainer(
          duration: animationState.openDuration,
          padding: animationState.containerPadding,
          height: animationState.containerHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.p32),
            color: Colors.white,
          ),
          child: Column(
            children: [
              //-------------------------------------------------------------------
              // Bloc switch pour choix du form
              //-------------------------------------------------------------------

              if (animationState.isOpened)
                AnimatedOpacity(
                  duration: animationState.openDuration,
                  opacity: animationState.switchOpacity,
                  child: AnimatedContainer(
                    duration: animationState.openDuration,
                    padding: animationState.switchPadding,
                    height: animationState.switchHeight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        //-------------------------------------------------------------------
                        // Titre product
                        //-------------------------------------------------------------------

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _switchValue = false;
                              });
                              animationController.toProduct();
                            },
                            child: ConstrainedBox(
                              constraints: const BoxConstraints.expand(),
                              child: const Material(
                                color: Colors.transparent,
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

                        //-------------------------------------------------------------------
                        // Switch
                        //-------------------------------------------------------------------

                        Transform.scale(
                          scale: .9,
                          child: Switch(
                            value: _switchValue,
                            onChanged: (value) {
                              setState(() {
                                _switchValue = value;
                              });
                              animationController.toggleProductCategory();
                            },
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

                        //-------------------------------------------------------------------
                        // Titre category
                        //-------------------------------------------------------------------

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _switchValue = true;
                              });
                              animationController.toCategory();
                            },
                            child: ConstrainedBox(
                              constraints: const BoxConstraints.expand(),
                              child: const Material(
                                color: Colors.transparent,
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

              //-------------------------------------------------------------------
              // Champ de text pour saisie product ou category
              //-------------------------------------------------------------------

              Expanded(
                child: Center(
                  child: AppTextField(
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
                    validator: (value) => NotEmptyValidator().validate(value),
                    hasError: false,
                  ),
                ),
              ),

              //-------------------------------------------------------------------
              // Dropdown pour choix category
              //-------------------------------------------------------------------
              
              if (animationState.isOpened)
                AnimatedOpacity(
                  duration: animationState.opacityDuration,
                  opacity: animationState.dropdownOpacity,
                  child: AnimatedContainer(
                    duration: animationState.openDuration,
                    padding: animationState.dropdownPadding,
                    height: animationState.dropdownHeight,
                    child: AppDropdown(
                      value: _defaultCategoryName,
                      items: [
                        DropdownMenuItem(
                          value: _defaultCategoryName,
                          child: Text(_defaultCategoryName),
                        ),
                        ...categories.map((e) => DropdownMenuItem(
                              value: e.name,
                              child: Text(e.name),
                            ))
                      ],
                      color: AppColors.shopping,
                      onChanged: (categoryName) {
                        final ProductCategory category =
                            ProductCategoryFilters.byName(
                                    list: categories,
                                    name: categoryName as String)
                                .result
                                .first;
                        setState(() => _selectedCategoryId = category.id);
                      },
                      validator: (value) {
                        if (animationState.isProduct) {
                          return DropdownProductCategoryValidator().validate(
                            value.toString(),
                            _defaultCategoryName,
                          );
                        }
                        return null;
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
