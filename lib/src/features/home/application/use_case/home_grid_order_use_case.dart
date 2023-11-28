import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/home/application/providers/home_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_grid_order_use_case.g.dart';

class HomeGridOrderUseCase {
  HomeGridOrderUseCase(this.ref);

  final Ref ref;

  Future<void> reorderHomeGrid(int oldIndex, int newIndex) async {
    final notifier = ref.read(homeGridOrderProvider.notifier);
    final state = ref.watch(homeGridOrderProvider);
    state.whenData((value) {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final item = value.removeAt(oldIndex);
      value.insert(newIndex, item);
      notifier.updateOrder(value);
    });
  }
}

@riverpod
HomeGridOrderUseCase homeGridOrderUseCase(HomeGridOrderUseCaseRef ref) {
  return HomeGridOrderUseCase(ref);
}
