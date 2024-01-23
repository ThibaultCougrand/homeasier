import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';

part 'shopping_list_sorts.freezed.dart';

@freezed
class ShoppingListSorts with _$ShoppingListSorts {
  ShoppingListSorts._();

  factory ShoppingListSorts.byLastUpdate({List<ShoppingList>? list}) =
      _ByLastUpdate;
  factory ShoppingListSorts.byPosition({List<ShoppingList>? list}) =
      _ByPosition;

  List<ShoppingList> get result {
    return when(
      byLastUpdate: (list) {
        List<ShoppingList> uList = [];
        uList.addAll(list ?? []);
        uList.sort((a, b) => a.lastUpdate.compareTo(b.lastUpdate));
        return uList;
      },
      byPosition: (list) {
        List<ShoppingList> uList = [];
        uList.addAll(list ?? []);
        uList.sort((a, b) => a.position.compareTo(b.position));
        return uList;
      },
    );
  }

  static List<ShoppingList> appliSorts(
    List<ShoppingList> list,
    List<ShoppingListSorts> sorts,
  ) {
    List<ShoppingList> finalList = list;
    for (ShoppingListSorts sort in sorts) {
      finalList = sort.copyWith(list: finalList).result;
    }
    return finalList;
  }
}
