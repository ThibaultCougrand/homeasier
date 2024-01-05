import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/i_shopping_list_remote_repository.dart';

class ShoppingListRemoteRepository implements IShoppingListRemoteRepository {
  ShoppingListRemoteRepository(this.ref);

  final Ref ref;

  @override
  Future<List<ShoppingList>> fetchMarkets() {
    // TODO: implement fetchMarkets
    throw UnimplementedError();
  }

  @override
  Future<String> setMarket(ShoppingList postIt) {
    // TODO: implement setMarket
    throw UnimplementedError();
  }
}
