import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_list_providers.dart';
import 'package:homeasier/src/features/shopping/presentation/home/components/shopping_home_item_list.dart';
import 'package:homeasier/src/features/shopping/presentation/home/components/shopping_new_shopping_list.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/features_home_appbar.dart';

class ShoppingHomePage extends ConsumerStatefulWidget {
  const ShoppingHomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingHomePageState();
}

class _ShoppingHomePageState extends ConsumerState<ShoppingHomePage> {
  @override
  Widget build(BuildContext context) {
    final shoppingList = ref.watch(shoppingListListProvider);

    return Scaffold(
      body: CustomScrollView(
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
                      showDialog(
                        context: context,
                        builder: (context) => const ShoppingNewShoppingList(),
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
                onReorder: (oldIndex, newIndex) {
                  /*setState(() {
                  if (oldIndex < newIndex) {
                    newIndex -= 1;
                  }
                  final Market item = markets.removeAt(oldIndex);
                  markets.insert(newIndex, item);
                });*/
                },
                itemBuilder: (context, index) {
                  return ReorderableDragStartListener(
                    index: index,
                    key: Key('$index'),
                    child: ShoppingHomeItemList(
                        shoppingList: allShoppingList[index]),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
