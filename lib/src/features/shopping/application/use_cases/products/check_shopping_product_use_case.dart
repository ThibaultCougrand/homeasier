import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'check_shopping_product_use_case.g.dart';

class CheckShoppingProductUseCase {
  CheckShoppingProductUseCase(this.ref);

  final Ref ref;

  Future<void> execute(Product product) async {
    try {
      final repo = ref.read(productsRemoteRepositoryProvider);
      final listId = ref.read(shoppingListOpenedIdProvider);

      final updatedProduct = product.copyWith(
        isChecked: !product.isChecked,
        lastUpdate: DateTime.now(),
      );

      await repo.updateProduct(updatedProduct);

      ref
          .read(productListProvider(listId).notifier)
          .updateProduct(updatedProduct);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
CheckShoppingProductUseCase checkShoppingProductUseCase(
    CheckShoppingProductUseCaseRef ref) {
  return CheckShoppingProductUseCase(ref);
}
