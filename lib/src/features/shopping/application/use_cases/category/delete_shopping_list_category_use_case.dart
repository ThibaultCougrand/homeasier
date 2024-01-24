import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_shopping_list_category_use_case.g.dart';

class DeleteShoppingListCategoryUseCase {
  DeleteShoppingListCategoryUseCase(this.ref);

  final Ref ref;

  Future<void> execute(ProductCategory category) async {
    final repo = ref.read(productCategoryRemoteRepositoryProvider);

    repo.deleteCategory(category);

    ref.read(productCategoryListProvider(
      ref.read(shoppingListOpenedIdProvider),
    ).notifier).deleteCategory(category.id);
  }
}

@riverpod
DeleteShoppingListCategoryUseCase deleteShoppingListCategoryUseCase(
    DeleteShoppingListCategoryUseCaseRef ref) {
  return DeleteShoppingListCategoryUseCase(ref);
}
