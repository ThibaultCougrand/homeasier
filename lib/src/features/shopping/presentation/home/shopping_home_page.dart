import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/application/services/market_service.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class ShoppingHomePage extends ConsumerStatefulWidget {
  const ShoppingHomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingHomePageState();
}

class _ShoppingHomePageState extends ConsumerState<ShoppingHomePage> {
  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<Market>> asyncMarkets =
        ref.watch(marketServiceProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: BodyText('Listes de courses'.hardcoded),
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
                  label: BodyText('Magasin'.hardcoded),
                ),
              ),
              gapH20,
            ]),
          ),
          asyncMarkets.when(
            loading: () => SliverList(
              delegate: SliverChildListDelegate([
                const Center(child: CircularProgressIndicator()),
              ]),
            ),
            error: (error, stackTrace) => SliverList(
              delegate: SliverChildListDelegate([
                Center(child: ErrorWidget(error)),
              ]),
            ),
            data: (markets) {
              markets.sort((a, b) => a.position.compareTo(b.position));
              return SliverReorderableList(
                itemCount: markets.length,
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
                    child: Container(
                      color: AppColors.shopping,
                      margin: const EdgeInsets.all(AppSizes.p16),
                      padding: const EdgeInsets.all(AppSizes.p16),
                      child: Center(child: BodyText(markets[index].name)),
                    ),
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
