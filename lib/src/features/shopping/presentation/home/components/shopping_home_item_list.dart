import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/components/shopping_update_shopping_list.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingHomeItemList extends ConsumerWidget {
  const ShoppingHomeItemList({super.key, required this.shoppingList});

  final ShoppingList shoppingList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);

    return GestureDetector(
      onTap: () => router.goNamedWithParams(
        context,
        AppRoute.shoppingList.name,
        {'listID': shoppingList.id},
      ),
      child: Container(
        width: 200,
        constraints: const BoxConstraints(maxWidth: 400),
        margin: const EdgeInsets.all(AppSizes.p8),
        padding: const EdgeInsets.all(AppSizes.p8),
        decoration: BoxDecoration(
          color: AppColors.shopping,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.p12),
                child: BodyText(
                  shoppingList.name,
                  color: Colors.white,
                  size: 20,
                  isBold: true,
                  overflow: TextOverflow.clip,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                AppBottomSheet.showModal(
                  context: context,
                  padding: const EdgeInsets.only(
                      top: 10, left: 30, right: 30, bottom: 30),
                  child: ShoppingUpdateShoppingList(shoppingList: shoppingList),
                );
              },
              child: Container(
                height: 60,
                width: 110,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(
                      Icons.more_horiz_rounded,
                      size: 35,
                      color: AppColors.shopping,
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
