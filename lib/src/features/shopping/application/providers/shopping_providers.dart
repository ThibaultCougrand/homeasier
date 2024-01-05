import 'package:homeasier/src/features/shopping/domain/shopping_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/i_shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@riverpod
class ShoppingListList extends _$ShoppingListList {
  @override
  FutureOr<List<ShoppingList>> build() {
    return init();
  }

  /// Ordone la liste des listes de courses par position
  List<ShoppingList> _sortList(List<ShoppingList> list) {
    list.sort((a, b) => a.position.compareTo(b.position));
    return list;
  }

  Future<List<ShoppingList>> init() async {
    final shoppingList = await ref
        .read(shoppingListRemoteRepositoryProvider)
        .fetchShoppingList();
    _sortList(shoppingList);
    return shoppingList;
  }

  /// Ajout d'une liste de course
  void addPostIt(ShoppingList newList) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newList);
      state = AsyncValue.data(stateCopy);
      _sortList(state.value!);
    }
  }
}
