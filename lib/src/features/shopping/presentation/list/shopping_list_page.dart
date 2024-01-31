import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_filters.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_filters.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_category_container.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_new_category_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListPage extends ConsumerWidget {
  const ShoppingListPage({super.key, required this.listID});

  final String listID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    actionAfterBuild((p0) {
      ref.read(shoppingListOpenedIdProvider.notifier).change(listID);
    });

    ref.listen(
      shoppingListControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.shopping),
    );

    final shoppingList = ShoppingListFilters.getOne(
      list: ref.read(shoppingListListProvider).value!,
      id: listID,
    ).result.first;

    final productList = ref.watch(shoppingListUIProvider(listID));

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              gapH20,
              const ShoppingListCategoryForm(),
              gapH20,
              ...productList.when(
                loading: () => [
                  const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.shopping,
                    ),
                  ),
                ],
                error: (error, stackTrace) => [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Center(child: BodyText(error.toString(), size: 20)),
                        gapH12,
                        AppRoundedButton(
                          onPressed: () =>
                              ref.refresh(shoppingListUIProvider(listID)),
                          text: "Recharger".hardcoded,
                          primaryColor: AppColors.shopping,
                          icon: Icons.refresh_rounded,
                        ),
                      ],
                    ),
                  ),
                ],
                data: (productDatas) => productDatas.categories.map((category) {
                  if (category.name == "Autre" &&
                      ProductFilters.byCategoryId(
                        list: productDatas.products,
                        id: category.id,
                      ).result.isEmpty) {
                    return Container();
                  }
                  return ShoppingListCategoryContainer(
                    category: category,
                    products: ProductFilters.appliFilters(
                      list: productDatas.products,
                      filters: [
                        ProductFilters.byCategoryId(id: category.id),
                        ProductFilters.byArchived(flag: false),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
