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

  Future<List<ShoppingList>> init() async {
    final shoppingList = await ref
        .read(shoppingListRemoteRepositoryProvider)
        .fetchShoppingList();
    shoppingList.sort((a, b) => a.position.compareTo(b.position));
    return shoppingList;
  }
}
