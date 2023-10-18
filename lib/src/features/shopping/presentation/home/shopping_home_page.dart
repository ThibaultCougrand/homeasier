import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class ShoppingHomePage extends StatefulWidget {
  const ShoppingHomePage({super.key});

  @override
  State<ShoppingHomePage> createState() => _ShoppingHomePageState();
}

class _ShoppingHomePageState extends State<ShoppingHomePage> {
  final List<Market> testList = [
    Market(id: 1, name: 'Auchan', articleNumber: 12, position: 1),
    Market(id: 2, name: 'Carrefour', articleNumber: 21, position: 2),
    Market(id: 1, name: 'Super U', articleNumber: 41, position: 3),
  ];

  void _updateMarketListOrder(int oldIndex, int newIndex) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text('Listes de courses'.hardcoded),
            centerTitle: true,
            pinned: true,
            expandedHeight: 250,
            backgroundColor: AppColors.shopping,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                'assets/images/shopping_header.jpg',
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              gapH20,
              Padding(
                padding: const EdgeInsets.all(AppSizes.p16),
                child: ElevatedButton.icon(
                  style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all(AppColors.shopping),
                    padding: MaterialStateProperty.all(
                        const EdgeInsets.symmetric(vertical: AppSizes.p16)),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: Text('Magasin'.hardcoded),
                ),
              ),
              gapH20,
            ]),
          ),
          SliverReorderableList(
            itemCount: testList.length,
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (oldIndex < newIndex) {
                  newIndex -= 1;
                }
                final Market item = testList.removeAt(oldIndex);
                testList.insert(newIndex, item);
              });
            },
            itemBuilder: (context, index) {
              return ReorderableDragStartListener(
                index: index,
                key: Key('$index'),
                child: Container(
                  color: AppColors.shopping,
                  margin: const EdgeInsets.all(AppSizes.p16),
                  padding: const EdgeInsets.all(AppSizes.p16),
                  child: Center(child: Text(testList[index].name)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
