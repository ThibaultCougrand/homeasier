import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_filters.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_new_product_form.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_product_container.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_update_category_form.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListCategoryContainer extends ConsumerStatefulWidget {
  const ShoppingListCategoryContainer({
    super.key,
    required this.category,
    required this.products,
  });

  final ProductCategory category;
  final List<Product> products;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListCategoryContainerState();
}

class _ShoppingListCategoryContainerState
    extends ConsumerState<ShoppingListCategoryContainer> {
  final animationDuration = const Duration(milliseconds: 300);
  final animationOpDuration = const Duration(milliseconds: 150);
  final animationOpenDuration = const Duration(milliseconds: 300);
  final animationCloseDuration = const Duration(milliseconds: 100);
  bool isOpened = false;
  double _opacity = 0;
  late int _notifNumber;

  void toggleOpened() {
    if (!isOpened) {
      setState(() => isOpened = true);
      Timer(animationOpenDuration, () => setState(() => _opacity = 1));
    } else {
      setState(() => _opacity = 0);
      Timer(animationCloseDuration, () => setState(() => isOpened = false));
    }
  }

  @override
  void initState() {
    super.initState();
    _notifNumber = ProductFilters.byChecked(
      flag: false,
      list: widget.products,
    ).result.length;
  }

  @override
  Widget build(BuildContext context) {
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
              onTap: () => toggleOpened(),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSizes.p12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnimatedRotation(
                      duration: animationDuration,
                      turns: isOpened ? 0.25 : 0.75,
                      curve: Curves.easeInOut,
                      child: const Padding(
                        padding: EdgeInsets.all(AppSizes.p8),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.shopping,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_notifNumber > 0)
                            Container(
                              height: AppSizes.p24,
                              width: AppSizes.p24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.shopping,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: BodyText(
                                _notifNumber.toString(),
                                color: Colors.white,
                                size: AppSizes.p16,
                                isBold: true,
                              ),
                            ),
                          gapW8,
                          Heading2(
                            widget.category.name,
                            size: AppSizes.p16,
                            overflow: TextOverflow.clip,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        AppBottomSheet.showModal(
                          context: context,
                          padding: const EdgeInsets.only(
                              top: 10, left: 30, right: 30, bottom: 30),
                          child: ShoppingListUpdateCategoryForm(
                            category: widget.category,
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
            AnimatedContainer(
              duration: animationDuration,
              curve: Curves.easeIn,
              height: isOpened
                  ? (62 * (widget.products.length + 1)).toDouble()
                  : 0,
              child: AnimatedOpacity(
                duration: animationOpDuration,
                opacity: _opacity,
                child: Column(
                  children: [
                    ShoppingListProductForm(categoryId: widget.category.id),
                    gapH12,
                    ...widget.products.map(
                      (product) => ShoppingListProductContainer(
                        isChecked: false,
                        product: product,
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
