import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/components/shopping_home_item_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/components/shopping_new_shopping_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/controllers/shopping_home_controller.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/utils/async_value_ui.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_scrollbar.dart';
import 'package:homeasier/src/widgets/features_home_appbar.dart';

class ShoppingHomePage extends ConsumerStatefulWidget {
  const ShoppingHomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingHomePageState();
}

class _ShoppingHomePageState extends ConsumerState<ShoppingHomePage> {
  final _scrollController = ScrollController();
  bool _isOnDrag = false;

  @override
  Widget build(BuildContext context) {
    final shoppingList = ref.watch(shoppingListListProvider);
    final controller = ref.read(shoppingHomeControllerProvider.notifier);
    ref.listen(
      shoppingHomeControllerProvider,
      (_, state) => state.showAlertDialogOnError(context, AppColors.shopping),
    );

    return Scaffold(
      body: AppScrollbar(
        controller: _scrollController,
        color: AppColors.shopping,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            FeaturesHomeAppbar(
              title: 'Listes de courses'.hardcoded,
              color: AppColors.shopping,
              foregroundColor: Colors.white,
              imagePath: 'assets/images/shopping_header.jpg',
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                gapH16,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.p32),
                  child: AppRoundedButton(
                    onPressed: () {
                      if (shoppingList.hasValue) {
                        AppBottomSheet.showModal(
                          context: context,
                          child: const ShoppingNewShoppingList(),
                        );
                      }
                    },
                    text: 'Nouvelle liste'.hardcoded,
                    primaryColor: AppColors.shopping,
                    icon: Icons.add,
                  ),
                ),
                gapH8,
              ]),
            ),
            shoppingList.when(
              loading: () => SliverList(
                delegate: SliverChildListDelegate([
                  const Center(child: CircularProgressIndicator()),
                ]),
              ),
              // TODO : Ajouter un refresh
              error: (error, stackTrace) => SliverList(
                delegate: SliverChildListDelegate([
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Center(child: Text(error.toString())),
                  ),
                ]),
              ),
              data: (allShoppingList) {
                return SliverReorderableList(
                  itemCount: allShoppingList.length,
                  onReorderStart: (p0) => setState(() {
                    _isOnDrag = true;
                  }),
                  onReorderEnd: (p0) => setState(() {
                    _isOnDrag = false;
                  }),
                  onReorder: (oldIndex, newIndex) {
                    if (oldIndex < newIndex) {
                      newIndex -= 1;
                    }
                    controller.updateShoppingListPosition(
                      allShoppingList,
                      oldIndex,
                      newIndex,
                    );
                  },
                  itemBuilder: (context, index) {
                    return ReorderableDelayedDragStartListener(
                      index: index,
                      key: Key('$index'),
                      child: AnimatedPadding(
                        padding: EdgeInsets.symmetric(
                          horizontal: _isOnDrag ? 30 : 10,
                        ),
                        duration: const Duration(milliseconds: 300),
                        child: ShoppingHomeItemList(
                            shoppingList: allShoppingList[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
