import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class ShoppingHomePage extends StatelessWidget {
  ShoppingHomePage({super.key});

  final List<Market> testList = [
    Market(id: 1, name: 'Auchan', articleNumber: 12),
    Market(id: 2, name: 'Carrefour', articleNumber: 21),
    Market(id: 1, name: 'Super U', articleNumber: 41),
  ];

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
                    backgroundColor: MaterialStateProperty.all(AppColors.shopping),
                    padding: MaterialStateProperty.all(const EdgeInsets.symmetric(vertical: AppSizes.p16)),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Magasin'),
                ),
              ),
              gapH20,
              ...testList.map(
                (market) => Column(
                  children: [
                    ListTile(
                      title: Text(market.name),
                      titleAlignment: ListTileTitleAlignment.center,
                      tileColor: AppColors.shopping,
                      textColor: Colors.white,
                      trailing: Text('${market.articleNumber} Articles'),
                    ),
                    gapH12,
                  ],
                ),
              ),
              gapH20,
            ]),
          ),
        ],
      ),
    );
  }
}
