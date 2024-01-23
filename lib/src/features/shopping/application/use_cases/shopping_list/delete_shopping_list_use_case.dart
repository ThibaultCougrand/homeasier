import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/i_shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_shopping_list_use_case.g.dart';

class DeleteShoppingListUseCase {
  DeleteShoppingListUseCase(this.ref);

  final Ref ref;

  Future<void> execute(ShoppingList list) async {
    final repo = ref.read(shoppingListRemoteRepositoryProvider);

    await repo.deleteShoppingList(list);

    ref.read(shoppingListListProvider.notifier).deleteShoppingList(list.id);
  }
}

@riverpod
DeleteShoppingListUseCase deleteShoppingListUseCase(
    DeleteShoppingListUseCaseRef ref) {
  return DeleteShoppingListUseCase(ref);
}
