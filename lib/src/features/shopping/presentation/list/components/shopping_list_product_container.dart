import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_update_product_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/controllers/shopping_list_controller.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListProductContainer extends ConsumerWidget {
  const ShoppingListProductContainer({
    super.key,
    required this.product,
  });
  final Product product;

  //-------------------------------------------------------------------
  // Build
  //-------------------------------------------------------------------

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //-------------------------------------------------------------------
    // Variables de build
    //-------------------------------------------------------------------

    final controller = ref.read(shoppingListControllerProvider.notifier);

    //-------------------------------------------------------------------
    // UI
    //-------------------------------------------------------------------

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: AppSizes.p12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.shopping, width: 1),
        color: product.isChecked ? AppColors.shopping : Colors.white,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => controller.checkProduct(product),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.p4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //-------------------------------------------------------------------
              // Iconne Check
              //-------------------------------------------------------------------

              const Padding(
                padding: EdgeInsets.all(AppSizes.p4),
                child: Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: AppSizes.p32,
                ),
              ),

              //-------------------------------------------------------------------
              // Nom du produit
              //-------------------------------------------------------------------

              Flexible(
                child: Heading2(
                  product.name,
                  color: product.isChecked ? Colors.white : null,
                  size: AppSizes.p16,
                  overflow: TextOverflow.clip,
                ),
              ),

              //-------------------------------------------------------------------
              // Bouton modification
              //-------------------------------------------------------------------

              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () {
                  AppBottomSheet.showModal(
                    context: context,
                    padding: const EdgeInsets.only(
                        top: 10, left: 30, right: 30, bottom: 30),
                    child: ShoppingListUpdateProductForm(product: product),
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(AppSizes.p4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color:
                        product.isChecked ? Colors.white : AppColors.shopping,
                  ),
                  child: Icon(
                    Icons.more_horiz_rounded,
                    color:
                        product.isChecked ? AppColors.shopping : Colors.white,
                    size: AppSizes.p32,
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
