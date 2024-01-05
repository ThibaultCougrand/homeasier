import 'package:homeasier/src/features/shopping/domain/shopping_list.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@riverpod
class ShoppingListList extends _$ShoppingListList {
  @override
  FutureOr<List<ShoppingList>> build() {
    return init();
  }

  Future<List<ShoppingList>> init() async {
    final markets = [
      ShoppingList(
        id: 1,
        name: "Auchan",
        position: 1,
        lastUpdate: DateTime.now(),
      ),
      ShoppingList(
        id: 2,
        name: "Carrefour",
        position: 2,
        lastUpdate: DateTime.now(),
      ),
    ];
    markets.sort((a, b) => a.position.compareTo(b.position));
    return markets;
  }

  void change(List<ShoppingList> newValue) {
    state = AsyncValue.data(newValue);
  }
}
