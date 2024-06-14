// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_filters.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_ui_provider.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';
import 'package:homeasier/src/widgets/app_dropdown.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';
import 'package:homeasier/src/widgets/app_yes_no_dialog.dart';

class ShoppingListUpdateProductForm extends ConsumerStatefulWidget {
  const ShoppingListUpdateProductForm({
    super.key,
    required this.product,
  });
  final Product product;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListUpdateProductFormState();
}

class _ShoppingListUpdateProductFormState
    extends ConsumerState<ShoppingListUpdateProductForm> {

  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  late String _selectedCategoryId;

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
          .updateProduct(name, _selectedCategoryId, note, widget.product);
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
        text: "Êtes-vous sûr de vouloir supprimer ce produit ?".hardcoded,
      ),
    );
    if (confirmation != null && confirmation) {
      result = await ref
          .read(shoppingListControllerProvider.notifier)
          .deleteProduct(widget.product);

      if (context.mounted && result) {
        Navigator.pop(context);
      }
    }
  }

  void _takePhoto() {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        padding: const EdgeInsets.all(15),
        children: [
          ListTile(
            onTap: () {
              ref.read(shoppingListControllerProvider.notifier).takePhoto();
              Navigator.pop(context);
            },
            leading: const Icon(
              Icons.add_a_photo_rounded,
              size: 30,
              color: AppColors.shopping,
            ),
            title: BodyText(
              "Prendre une nouvelle photo".hardcoded,
              isBold: true,
            ),
          ),
          ListTile(
            onTap: () {
              ref.read(shoppingListControllerProvider.notifier).pickPhoto();
              Navigator.pop(context);
            },
            leading: const Icon(
              Icons.add_photo_alternate_rounded,
              size: 30,
              color: AppColors.shopping,
            ),
            title: BodyText(
              "Choisir une photo dans la galerie".hardcoded,
              isBold: true,
            ),
          ),
        ],
      ),
    );
  }

  //-------------------------------------------------------------------
  // Overrides
  //-------------------------------------------------------------------

  @override
  void initState() {
    _nameController.text = widget.product.name;
    _noteController.text = widget.product.note ?? "";
    _selectedCategoryId = widget.product.categoryId;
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
    final listId = ref.read(shoppingListOpenedIdProvider);
    final categories =
        ref.watch(shoppingListUIProvider(listId)).value!.categories;
    final hasPhoto = ref.watch(tempProductPhotoProvider) != null ||
        widget.product.photo.isNotEmpty;
    final hasTempPhoto = ref.watch(tempProductPhotoProvider) != null;
    final hasOnlyOnlinePhoto =
        ref.watch(tempProductPhotoProvider) == null &&
            widget.product.photo.isNotEmpty;

    final isUpdatable = (widget.product.name != name && name.isNotEmpty) ||
        (widget.product.note ?? "") != note ||
        _selectedCategoryId != widget.product.categoryId ||
        hasTempPhoto;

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
              placeholder: "Nom de l'article".hardcoded,
              primaryColor: AppColors.shopping,
              validator: (value) => NameValidator().validate(value),
              onChanged: (value) => setState(() {}),
              isLoading: state.isLoading,
            ),
            gapH16,

            //-------------------------------------------------------------------
            // Dropdown catégories
            //-------------------------------------------------------------------

            AppDropdown(
              value: ProductCategoryFilters.byId(
                list: categories,
                id: widget.product.categoryId,
              ).result.first.name,
              items: categories
                  .map((e) => DropdownMenuItem(
                        value: e.name,
                        child: Text(e.name),
                      ))
                  .toList(),
              color: AppColors.shopping,
              onChanged: (categoryName) {
                final ProductCategory category = ProductCategoryFilters.byName(
                        list: categories, name: categoryName as String)
                    .result
                    .first;
                setState(() => _selectedCategoryId = category.id);
              },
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
            gapH16,

            //-------------------------------------------------------------------
            // Bouton ajout de photo
            //-------------------------------------------------------------------

            AppRoundedButton(
              onPressed: () => _takePhoto(),
              text: hasPhoto
                  ? "Modifier la photo".hardcoded
                  : "Ajouter une photo".hardcoded,
              primaryColor: AppColors.shopping,
              icon: Icons.add_a_photo_rounded,
            ),
            gapH16,

            //-------------------------------------------------------------------
            // Affichage de la photo
            //-------------------------------------------------------------------

            if (hasPhoto)
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 300,
                  width: 220,
                  decoration: BoxDecoration(
                    //color: AppColors.shopping,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: hasTempPhoto
                      ? Image.file(ref.read(tempProductPhotoProvider)!.file)
                      : hasOnlyOnlinePhoto
                          ? Image.network(widget.product.photo)
                          : null,
                ),
              )
          ],
        ),
      ),
    );
  }
}
