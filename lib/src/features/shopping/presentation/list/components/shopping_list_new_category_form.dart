import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_input_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/app_validator.dart';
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
  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();
  final _focusNode = FocusNode();
  late bool _switchValue;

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
    if (_formKey.currentState!.validate()) {
      ref.read(shoppingListControllerProvider.notifier).addCategory(name);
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
    final state = ref.watch(shoppingListControllerProvider);
    final animationState = ref.watch(shoppingListInputAnimationProvider);
    final animationController =
        ref.read(shoppingListInputAnimationProvider.notifier);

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
                    child: const AppDropdown(
                      value: [],
                      items: [],
                      color: AppColors.shopping,
                      onChanged: null,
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
