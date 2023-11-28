import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/data/home_button_data.dart';
import 'package:homeasier/src/features/home/application/providers/home_providers.dart';
import 'package:homeasier/src/features/home/presentation/controllers/home_controller.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/widgets/app_scrollbar.dart';

class HomeGrid extends ConsumerWidget {
  const HomeGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(routerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    final buttonOrder = ref.watch(homeGridOrderProvider);

    return buttonOrder.when(
      data: (data) {
        return AppScrollbar(
          color: AppColors.home,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSizes.p12,
              mainAxisSpacing: AppSizes.p12,
              childAspectRatio: 1.6,
            ),
            padding: const EdgeInsets.all(AppSizes.p12),
            itemCount: HomeButtonData.getDatas.length,
            itemBuilder: (context, index) {
              final thisItem = HomeButtonData.getOrderedData(data)[index];

              return Draggable(
                data: index,
                feedback: Material(
                  child: HomeButton(
                    title: thisItem.name,
                    color: thisItem.color,
                    icon: thisItem.icon,
                    onPressed: () => router.pushNamed(context, thisItem.route),
                  ),
                ),
                childWhenDragging: GridTile(
                  child: Container(),
                ),
                child: DragTarget(
                  onWillAccept: (data) => true,
                  onAccept: (int oldIndex) {
                    controller.reorderHomeGrid(oldIndex, index);
                  },
                  builder: (context, candidateData, rejectedData) {
                    return HomeButton(
                      title: thisItem.name,
                      color: thisItem.color,
                      icon: thisItem.icon,
                      onPressed: () =>
                          router.pushNamed(context, thisItem.route),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
      error: (error, stackTrace) => Container(),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
