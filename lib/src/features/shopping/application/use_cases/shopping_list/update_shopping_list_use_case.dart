import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_list_providers.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/i_shopping_list_remote_repository.dart';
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

  Future<void> execute() async {}
}

@riverpod
UpdateShoppingListPositionUseCase updateShoppingListPositionUseCase(
    UpdateShoppingListPositionUseCaseRef ref) {
  return UpdateShoppingListPositionUseCase(ref);
}
