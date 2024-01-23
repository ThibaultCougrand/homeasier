import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_sorts.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/i_shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_list.g.dart';

@Riverpod(keepAlive: true)
class ShoppingListList extends _$ShoppingListList {
  @override
  FutureOr<List<ShoppingList>> build() {
    return init();
  }

  Future<List<ShoppingList>> init() async {
    final shoppingList = await ref
        .read(shoppingListRemoteRepositoryProvider)
        .fetchShoppingList();
    return ShoppingListSorts.byPosition(list: shoppingList).result;
  }

  /// Ajout d'une liste de course
  void addShoppingList(ShoppingList newList) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newList);
      state = AsyncValue.data(
        ShoppingListSorts.byPosition(list: stateCopy).result,
      );
    }
  }

  void updateShoppingList(ShoppingList list) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy[stateCopy.indexWhere((e) => e.id == list.id)] = list;
      state = AsyncValue.data(
        ShoppingListSorts.byPosition(list: stateCopy).result,
      );
    }
  }

  void deleteShoppingList(String id) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.removeAt(stateCopy.indexWhere((e) => e.id == id));
      state = AsyncValue.data(stateCopy);
    }
  }
}
