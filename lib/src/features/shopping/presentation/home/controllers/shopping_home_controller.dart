import 'package:homeasier/src/features/shopping/application/use_cases/add_shopping_list_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/update_shopping_list_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_home_controller.g.dart';

@riverpod
class ShoppingHomeController extends _$ShoppingHomeController {
  @override
  FutureOr<void> build() {}

  Future<bool> addShoppingList(String name) async {
    final useCase = ref.read(addShoppingListUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() => useCase.execute(name));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<bool> updateShoppingListName(
    String name,
    ShoppingList shoppingList,
  ) async {
    final useCase = ref.read(updateShoppingListNameUseCaseProvider);
    state = const AsyncValue.loading();
    final result =
        await AsyncValue.guard(() => useCase.execute(name, shoppingList));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }
}
