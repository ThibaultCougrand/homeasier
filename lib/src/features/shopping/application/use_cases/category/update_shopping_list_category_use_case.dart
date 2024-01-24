import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_shopping_list_category_use_case.g.dart';

class UpdateShoppingListCategoryUseCase {
  UpdateShoppingListCategoryUseCase(this.ref);

  final Ref ref;

  Future<void> execute(
    String name,
    String note,
    ProductCategory category,
  ) async {
    try {
      final repo = ref.read(productCategoryRemoteRepositoryProvider);

      final updatedShoppingList = category.copyWith(
        name: name,
        note: note,
        lastUpdate: DateTime.now(),
      );

      await repo.updateCategory(updatedShoppingList);

      ref
          .read(productCategoryListProvider(
            ref.read(shoppingListOpenedIdProvider),
          ).notifier)
          .updateCategory(updatedShoppingList);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
UpdateShoppingListCategoryUseCase updateShoppingListCategoryUseCase(
    UpdateShoppingListCategoryUseCaseRef ref) {
  return UpdateShoppingListCategoryUseCase(ref);
}
