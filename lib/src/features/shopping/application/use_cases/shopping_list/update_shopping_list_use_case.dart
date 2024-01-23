import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/i_shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_shopping_list_use_case.g.dart';

class UpdateShoppingListNameUseCase {
  UpdateShoppingListNameUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name, ShoppingList shoppingList) async {
    try {
      final repo = ref.read(shoppingListRemoteRepositoryProvider);

      final updatedShoppingList = shoppingList.copyWith(
        name: name,
        lastUpdate: DateTime.now(),
      );

      await repo.updateShoppingList(updatedShoppingList);

      ref
          .read(shoppingListListProvider.notifier)
          .updateShoppingList(updatedShoppingList);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
UpdateShoppingListNameUseCase updateShoppingListNameUseCase(
    UpdateShoppingListNameUseCaseRef ref) {
  return UpdateShoppingListNameUseCase(ref);
}

class UpdateShoppingListPositionUseCase {
  UpdateShoppingListPositionUseCase(this.ref);

  final Ref ref;

  Future<void> execute(
    List<ShoppingList> allList,
    int oldIndex,
    int newIndex,
  ) async {
    if (oldIndex != newIndex) {
      final rollbackUpdatedList = allList[oldIndex];

      try {
        final repo = ref.read(shoppingListRemoteRepositoryProvider);
        double newPosition;

        if (newIndex == 0) {
          newPosition = allList[0].position / 2;
        } else if (newIndex == allList.length - 1) {
          newPosition = allList[allList.length - 1].position + 0.5;
        } else {
          newPosition =
              (allList[newIndex - 1].position + allList[newIndex].position) / 2;
        }

        final updatedShoppingList = allList[oldIndex].copyWith(
          position: newPosition,
          lastUpdate: DateTime.now(),
        );

        ref
            .read(shoppingListListProvider.notifier)
            .updateShoppingList(updatedShoppingList);

        await repo.updateShoppingList(updatedShoppingList);
      } on IAppException {
        ref
            .read(shoppingListListProvider.notifier)
            .updateShoppingList(rollbackUpdatedList);
        rethrow;
      } catch (e) {
        ref
            .read(shoppingListListProvider.notifier)
            .updateShoppingList(rollbackUpdatedList);
        throw AppException.unknownError();
      }
    }
  }
}

@riverpod
UpdateShoppingListPositionUseCase updateShoppingListPositionUseCase(
    UpdateShoppingListPositionUseCaseRef ref) {
  return UpdateShoppingListPositionUseCase(ref);
}
