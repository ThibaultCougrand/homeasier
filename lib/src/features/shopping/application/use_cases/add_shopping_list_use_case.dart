import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_shopping_list_use_case.g.dart';

class AddShoppingListUseCase {
  AddShoppingListUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name) async {
    throw UnimplementedError();
  }
}

@riverpod
AddShoppingListUseCase addShoppingListUseCase(AddShoppingListUseCaseRef ref) {
  return AddShoppingListUseCase(ref);
}
