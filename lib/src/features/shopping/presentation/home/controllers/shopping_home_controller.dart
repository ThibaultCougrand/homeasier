import 'package:homeasier/src/features/shopping/application/use_cases/shopping_list/add_shopping_list_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/shopping_list/delete_shopping_list_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/shopping_list/update_shopping_list_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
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

  Future<void> updateShoppingListPosition(
    List<ShoppingList> allList,
    int oldIndex,
    int newIndex,
  ) async {
    final useCase = ref.read(updateShoppingListPositionUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => useCase.execute(allList, oldIndex, newIndex),
    );
  }

  Future<bool> deleteShoppingList(
    ShoppingList shoppingList,
  ) async {
    final useCase = ref.read(deleteShoppingListUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() => useCase.execute(shoppingList));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }
}
