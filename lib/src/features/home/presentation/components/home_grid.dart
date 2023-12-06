import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/data/home_button_data.dart';
import 'package:homeasier/src/features/home/application/providers/home_grid_order_provider.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/widgets/app_scrollbar.dart';
import 'package:reorderable_grid_view/reorderable_grid_view.dart';

class HomeGrid extends ConsumerWidget {
  const HomeGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    final buttonOrder = ref.watch(homeGridOrderProvider);

    return buttonOrder.when(
      data: (orderGrid) {
        return AppScrollbar(
          color: AppColors.home,
          child: ReorderableGridView.builder(
            physics: const ClampingScrollPhysics(),
            dragStartDelay: const Duration(milliseconds: 300),
            dragWidgetBuilderV2: DragWidgetBuilderV2(
              isScreenshotDragWidget: false,
              builder: (index, child, screenshot) {
                return child;
              },
            ),
            onReorder: (oldIndex, newIndex) =>
                controller.reorderHomeGrid(oldIndex, newIndex),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSizes.p12,
              mainAxisSpacing: AppSizes.p12,
              childAspectRatio: 1.6,
            ),
            padding: const EdgeInsets.all(AppSizes.p12),
            itemCount: HomeButtonData.getDatas.length,
            itemBuilder: (context, index) {
              final thisItem = HomeButtonData.getOrderedData(orderGrid)[index];

              return HomeButton(
                key: ValueKey(thisItem.id),
                title: thisItem.name,
                color:
                    thisItem.isDisabled ? AppColors.disabled : thisItem.color,
                icon: thisItem.icon,
                onPressed: () => thisItem.isDisabled
                    ? null
                    : router.pushNamed(context, thisItem.route),
              );
            },
          ),
        );
      },
      // TODO : erreur custom
      error: (error, stackTrace) => Container(),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
