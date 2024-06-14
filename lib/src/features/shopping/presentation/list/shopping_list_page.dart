import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_category_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_input_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_category_container.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_global_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_filters_ui_providers.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_ui_provider.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_scrollbar.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListPage extends ConsumerWidget {
  ShoppingListPage({super.key, required this.listID});
  final String listID;

  //-------------------------------------------------------------------
  // Variables
  //-------------------------------------------------------------------

  final _scrollController = ScrollController();

  //-------------------------------------------------------------------
  // Build
  //-------------------------------------------------------------------

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //-------------------------------------------------------------------
    // After Build
    //-------------------------------------------------------------------

    actionAfterBuild((p0) {
      ref.read(shoppingListOpenedIdProvider.notifier).change(listID);
    });

    //-------------------------------------------------------------------
    // Gestion erreurs
    //-------------------------------------------------------------------

    ref.listen(
      shoppingListControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.shopping),
    );

    //-------------------------------------------------------------------
    // Variables de build
    //-------------------------------------------------------------------

    final shoppingListName = ref.watch(getOneListProvider(listID))?.name;
    final categoriesLength = ref.watch(categoriesLengthProvider(listID));
    final animationState = ref.watch(shoppingListInputAnimationProvider);
    final animationController =
        ref.watch(shoppingListInputAnimationProvider.notifier);

    //-------------------------------------------------------------------
    // Fonctions de build
    //-------------------------------------------------------------------

    void openCloseCategoriesContainer(WidgetRef ref) {
      final List<ProductCategory> openedCategories = [];
      final List<ProductCategory> closedCategories = [];
      final listContent = ref.read(shoppingListUIProvider(listID));
      if (listContent.hasValue && listContent.value != null) {
        for (final category in listContent.value!.categories) {
          final state =
              ref.read(shoppingListCategoryAnimationProvider(category));
          if (state.isOpened) {
            openedCategories.add(category);
          } else {
            closedCategories.add(category);
          }
        }
        final categories =
            closedCategories.isEmpty ? openedCategories : closedCategories;
        for (final category in categories) {
          final controller = ref
              .read(shoppingListCategoryAnimationProvider(category).notifier);
          final state =
              ref.read(shoppingListCategoryAnimationProvider(category));
          if (!state.isAnimated) {
            controller.toggleAnim();
          }
        }
      }
    }

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return Scaffold(
      appBar: AppBar(
        title: Heading1(shoppingListName ?? ''.hardcoded),
        backgroundColor: AppColors.shopping,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () => openCloseCategoriesContainer(ref),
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
      body: Stack(
        children: [
          //-------------------------------------------------------------------
          // Global Form
          //-------------------------------------------------------------------

          const Positioned(
            left: AppSizes.p20,
            top: AppSizes.p20,
            right: AppSizes.p20,
            child: ShoppingListGlobalForm(),
          ),

          //-------------------------------------------------------------------
          // Overlay du global form
          //-------------------------------------------------------------------

          Positioned(
            left: 0,
            top: 0,
            child: GestureDetector(
              onTap: () {
                animationController.toggleAnim();
                unfocusKeyboard(context);
              },
              child: AnimatedContainer(
                duration: animationState.openDuration,
                color: animationState.overlayColor,
                height: animationState.overlaySize,
                width: animationState.overlaySize,
              ),
            ),
          ),

          //-------------------------------------------------------------------
          // Effet Gradient derrière global form
          //-------------------------------------------------------------------

          Positioned(
            left: AppSizes.p20,
            top: 0,
            right: AppSizes.p20,
            child: Container(
              height: 100,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.7, 1],
                  colors: [Colors.white, Colors.white10],
                ),
              ),
            ),
          ),

          //-------------------------------------------------------------------
          // Liste de blocs catégories
          //-------------------------------------------------------------------

          Positioned(
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            child: categoriesLength.when(
              //-------------------------------------------------------------------
              // Data
              //-------------------------------------------------------------------

              data: (length) => AppScrollbar(
                controller: _scrollController,
                color: AppColors.shopping,
                child: AnimatedList(
                  padding: const EdgeInsets.only(
                    top: 100,
                    left: AppSizes.p20,
                    right: AppSizes.p20,
                  ),
                  controller: _scrollController,
                  initialItemCount: length,
                  itemBuilder: (context, index, animation) {
                    return ShoppingListCategoryContainer(
                      index: index,
                      listID: listID,
                    );
                  },
                ),
              ),

              //-------------------------------------------------------------------
              // Error
              //-------------------------------------------------------------------

              error: (error, stackTrace) => Padding(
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

              //-------------------------------------------------------------------
              // Loading
              //-------------------------------------------------------------------

              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: AppColors.shopping,
                ),
              ),
            ),
          ),

          // Positioned(
          //   left: 0,
          //   top: 0,
          //   right: 0,
          //   bottom: 0,
          //   child: AppScrollbar(
          //     controller: _scrollController,
          //     color: AppColors.shopping,
          //     child: SingleChildScrollView(
          //       controller: _scrollController,
          //       child: Padding(
          //         padding: const EdgeInsets.symmetric(horizontal: AppSizes.p20),
          //         child: Column(
          //           children: [
          //             const SizedBox(height: 100),

          //             //-------------------------------------------------------------------
          //             // Chargement du provider list
          //             //-------------------------------------------------------------------

          //             ...productList.when(
          //               //-------------------------------------------------------------------
          //               // Loading
          //               //-------------------------------------------------------------------

          //               loading: () => [
          //                 const Center(
          //                   child: CircularProgressIndicator(
          //                     color: AppColors.shopping,
          //                   ),
          //                 ),
          //               ],

          //               //-------------------------------------------------------------------
          //               // Error
          //               //-------------------------------------------------------------------

          //               error: (error, stackTrace) => [
          //                 Padding(
          //                   padding: const EdgeInsets.symmetric(horizontal: 20),
          //                   child: Column(
          //                     children: [
          //                       Center(
          //                           child:
          //                               BodyText(error.toString(), size: 20)),
          //                       gapH12,
          //                       AppRoundedButton(
          //                         onPressed: () => ref
          //                             .refresh(shoppingListUIProvider(listID)),
          //                         text: "Recharger".hardcoded,
          //                         primaryColor: AppColors.shopping,
          //                         icon: Icons.refresh_rounded,
          //                       ),
          //                     ],
          //                   ),
          //                 ),
          //               ],

          //               //-------------------------------------------------------------------
          //               // Data
          //               //-------------------------------------------------------------------

          //               data: (productDatas) {
          //                 for (final category in productDatas.categories) {
          //                   if (!(category.name ==
          //                           ProductCategory.otherCategoryName &&
          //                       ProductFilters.byCategoryId(
          //                         list: productDatas.products,
          //                         id: category.id,
          //                       ).result.isEmpty &&
          //                       productDatas.categories.length > 1)) {
          //                     List<Product> productList =
          //                         ProductFilters.appliFilters(
          //                       list: productDatas.products,
          //                       filters: [
          //                         ProductFilters.byCategoryId(id: category.id),
          //                         ProductFilters.byArchived(flag: false),
          //                       ],
          //                     );

          //                     productList =
          //                         ProductSorts.byIsChecked(list: productList)
          //                             .result;

          //                     categoriesUI.add(ShoppingListCategoryContainer(
          //                       category: category,
          //                       products: productList,
          //                     ));
          //                   }
          //                 }
          //                 return categoriesUI;
          //               },
          //             ),
          //           ],
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ].reversed.toList(),
      ),
    );
  }
}
