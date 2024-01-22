import 'package:homeasier/src/features/shopping/application/use_cases/category/add_shopping_list_category_use_case.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_controller.g.dart';

@riverpod
class ShoppingListController extends _$ShoppingListController {
  @override
  FutureOr<void> build() {}

  Future<void> addCategory(String name) async {
    final useCase = ref.read(addShoppingListCategoryUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute(name));
  }
}
