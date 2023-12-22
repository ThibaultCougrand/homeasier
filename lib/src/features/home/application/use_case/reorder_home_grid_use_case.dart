import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/home/application/providers/home_providers.dart';
import 'package:homeasier/src/features/home/persistence/local/i_home_grid_order_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reorder_home_grid_use_case.g.dart';

class ReorderHomeGridUseCase {
  ReorderHomeGridUseCase(this.ref);

  final Ref ref;

  Future<void> execute(int oldIndex, int newIndex) async {
    try {
      final repo = ref.read(homeGridOrderLocalRepositoryProvider);
      final notifier = ref.read(homeGridOrderProvider.notifier);
      final datas = ref.watch(homeGridOrderProvider);

      if (datas.hasValue && datas.value != null) {
        final orderList = datas.value!;
        final item = orderList.removeAt(oldIndex);
        orderList.insert(newIndex, item);
        await repo.setHomeGridOrder(orderList);
        notifier.change(orderList);
      }
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
ReorderHomeGridUseCase reorderHomeGridUseCase(ReorderHomeGridUseCaseRef ref) {
  return ReorderHomeGridUseCase(ref);
}
