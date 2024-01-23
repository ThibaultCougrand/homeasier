import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_list.freezed.dart';
part 'shopping_list.g.dart';

@freezed
class ShoppingList with _$ShoppingList {
  factory ShoppingList({
    @Default("") String id,
    required String name,
    required double position,
    required DateTime lastUpdate,
    required String userID,
    required List<String> sharedWith,
  }) = _ShoppingList;

  factory ShoppingList.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListFromJson(json);
}
