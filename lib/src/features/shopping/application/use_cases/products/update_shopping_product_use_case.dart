import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_shopping_product_use_case.g.dart';

class UpdateShoppingProductUseCase {
  UpdateShoppingProductUseCase(this.ref);

  final Ref ref;

  Future<void> execute(
    String name,
    String categoryId,
    String note,
    // Photo
    Product product,
  ) async {
    try {
      final repo = ref.read(productsRemoteRepositoryProvider);

      final updatedProduct = product.copyWith(
        name: name,
        categoryId: categoryId,
        note: note,
        //photo: ,
        lastUpdate: DateTime.now(),
      );

      await repo.updateProduct(updatedProduct);

      ref
          .read(productListProvider(
            ref.read(shoppingListOpenedIdProvider),
          ).notifier)
          .updateProduct(updatedProduct);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
UpdateShoppingProductUseCase updateShoppingProductUseCase(
    UpdateShoppingProductUseCaseRef ref) {
  return UpdateShoppingProductUseCase(ref);
}
