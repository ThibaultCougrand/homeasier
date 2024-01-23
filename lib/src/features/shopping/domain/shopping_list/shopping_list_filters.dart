import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';

part 'shopping_list_filters.freezed.dart';

@freezed
class ShoppingListFilters with _$ShoppingListFilters {
  ShoppingListFilters._();

  factory ShoppingListFilters.getOne({
    List<ShoppingList>? list,
    required String id,
  }) = _GetOne;

  List<ShoppingList> get result {
    return when(
      getOne: (list, id) {
        list ??= [];
        return list.where((e) => e.id == id).toList();
      },
    );
  }

  static List<ShoppingList> appliFilters(
    List<ShoppingList> list,
    List<ShoppingListFilters> filters,
  ) {
    List<ShoppingList> finalList = list;
    for (ShoppingListFilters filter in filters) {
      finalList = filter.copyWith(list: finalList).result;
    }
    return finalList;
  }
}
