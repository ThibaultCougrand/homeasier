import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/products_providers.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_list_providers.dart';
import 'package:homeasier/src/features/shopping/presentation/liste/components/shopping_list_category_container.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_text.dart';
import 'package:homeasier/src/widgets/app_text_field.dart';

class ShoppingListPage extends ConsumerWidget {
  const ShoppingListPage({super.key, required this.listID});

  final String listID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shoppingList = ref
        .read(shoppingListListProvider)
        .value!
        .where((e) => e.id == listID)
        .first;

    final productList = ref.watch(productsProvider(listID));
    final categoryList = ref.watch(productsCategoriesProvider(listID));

    return Scaffold(
      appBar: AppBar(
        title: Heading1(shoppingList.name),
        //centerTitle: true,
        backgroundColor: AppColors.shopping,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.format_line_spacing_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.history_rounded),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.check_circle_outline_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.p16),
        child: Column(
          children: [
            gapH20,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.p12),
              child: AppTextField(
                placeholder: "Nouvelle catégorie".hardcoded,
                primaryColor: AppColors.shopping,
                hasButton: true,
                iconButton: Icons.add_rounded,
                iconButtonColor: Colors.white,
                buttonClick: () {},
              ),
            ),
            gapH20,
            ...productList.when(
              loading: () => [
                const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.shopping,
                  ),
                ),
              ],
              // TODO : Ajouter un refresh
              error: (error, stackTrace) => [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Center(child: Text(error.toString())),
                ),
              ],
              data: (loadedProducts) => categoryList.when(
                loading: () => [
                  const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.shopping,
                    ),
                  ),
                ],
                // TODO : Ajouter un refresh
                error: (error, stackTrace) => [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Center(child: Text(error.toString())),
                  ),
                ],
                data: (categories) => categories
                    .map((category) => ShoppingListCategoryContainer(
                          category: category,
                          products: loadedProducts
                              .where((product) =>
                                  product.categoryId == category.id)
                              .toList(),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
