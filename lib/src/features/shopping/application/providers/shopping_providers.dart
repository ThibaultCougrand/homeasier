import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@Riverpod(keepAlive: true)
class ShoppingListOpenedId extends _$ShoppingListOpenedId {
  @override
  String build() {
    return "";
  }

  void change(String newValue) {
    state = newValue;
  }
}