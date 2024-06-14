import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/presentation/list/animations/shopping_list_category_animation.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_new_product_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_product_container.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_update_category_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_filters_ui_providers.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListCategoryContainer extends ConsumerWidget {
  const ShoppingListCategoryContainer({
    super.key,
    required this.index,
    required this.listID,
  });
  final int index;
  final String listID;

  //-------------------------------------------------------------------
  // Build
  //-------------------------------------------------------------------

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //-------------------------------------------------------------------
    // Variables de build
    //-------------------------------------------------------------------

    final category = ref.watch(getOneCategoryProvider(index, listID));
    final notifNumber =
        ref.watch(getNotifProductCheckedProvider(category.id, listID));
    final productsLength =
        ref.watch(productsLengthProvider(category.id, listID));
    final animationController =
        ref.read(shoppingListCategoryAnimationProvider(category).notifier);
    final animationValue =
        ref.watch(shoppingListCategoryAnimationProvider(category));

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.p20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.shopping, width: 1),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.p8),
        child: Column(
          children: [
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () => !animationValue.isAnimated
                  ? animationController.toggleAnim()
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSizes.p12),

                //-------------------------------------------------------------------
                // Header
                //-------------------------------------------------------------------

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //-------------------------------------------------------------------
                    // Flèche avec rotation
                    //-------------------------------------------------------------------

                    AnimatedRotation(
                      duration: animationValue.openDuration,
                      turns: animationValue.isOpened ? 0.25 : 0.75,
                      curve: Curves.easeInOut,
                      child: const Padding(
                        padding: EdgeInsets.all(AppSizes.p8),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.shopping,
                        ),
                      ),
                    ),

                    //-------------------------------------------------------------------
                    // Nom de la catégorie
                    //-------------------------------------------------------------------

                    Flexible(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (notifNumber > 0)
                            Container(
                              height: AppSizes.p24,
                              width: AppSizes.p24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.shopping,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: BodyText(
                                notifNumber.toString(),
                                color: Colors.white,
                                size: AppSizes.p16,
                                isBold: true,
                              ),
                            ),
                          gapW8,
                          Heading2(
                            category.name,
                            size: AppSizes.p16,
                            overflow: TextOverflow.clip,
                          ),
                        ],
                      ),
                    ),

                    //-------------------------------------------------------------------
                    // Bouton de modification
                    //-------------------------------------------------------------------

                    IconButton(
                      onPressed: () {
                        AppBottomSheet.showModal(
                          context: context,
                          padding: const EdgeInsets.only(
                              top: 10, left: 30, right: 30, bottom: 30),
                          child: ShoppingListUpdateCategoryForm(
                            category: category,
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.more_horiz_rounded,
                        color: AppColors.shopping,
                        size: AppSizes.p32,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //-------------------------------------------------------------------
            // Container de la liste des articles
            //-------------------------------------------------------------------

            AnimatedContainer(
              duration: animationValue.openDuration,
              curve: animationValue.isOpened ? Curves.easeInOut : Curves.easeIn,
              height: animationValue.isOpened
                  ? (62 * (productsLength + 1)).toDouble()
                  : 0,
              child: AnimatedOpacity(
                duration: animationValue.opacityDuration,
                opacity: animationValue.opacity,
                child: Column(
                  children: [
                    ShoppingListProductForm(categoryId: category.id),
                    gapH12,
                    Expanded(
                      child: AnimatedList(
                        initialItemCount: productsLength,
                        itemBuilder: (context, index, animation) {
                          return ShoppingListProductContainer(
                            index: index,
                            listID: listID,
                            categoryId: category.id,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
