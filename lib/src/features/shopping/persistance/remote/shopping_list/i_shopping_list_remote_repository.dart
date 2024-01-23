import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_shopping_list_remote_repository.g.dart';

abstract class IShoppingListRemoteRepository {
  Future<List<ShoppingList>> fetchShoppingList();
  Future<String> setShoppingList(ShoppingList list);
  Future<void> updateShoppingList(ShoppingList list);
  Future<void> deleteShoppingList(ShoppingList list);
}

@Riverpod(keepAlive: true)
IShoppingListRemoteRepository shoppingListRemoteRepository(
    ShoppingListRemoteRepositoryRef ref) {
  return ShoppingListRemoteRepository(ref);
}
