import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_shopping_product_use_case.g.dart';

class DeleteShoppingProductUseCase {
  DeleteShoppingProductUseCase(this.ref);

  final Ref ref;

  Future<void> execute(Product product) async {
    final repo = ref.read(productsRemoteRepositoryProvider);
    final listId = ref.read(shoppingListOpenedIdProvider);

    repo.deleteProduct(product);

    ref.read(productListProvider(listId).notifier).deleteProduct(product.id);
  }
}

@riverpod
DeleteShoppingProductUseCase deleteShoppingProductUseCase(DeleteShoppingProductUseCaseRef ref) {
  return DeleteShoppingProductUseCase(ref);
}