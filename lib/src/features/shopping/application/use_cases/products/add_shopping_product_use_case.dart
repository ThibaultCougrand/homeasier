import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_shopping_product_use_case.g.dart';

class AddShoppingProductUseCase {
  AddShoppingProductUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name, String categoryId) async {
    try {
      final repo = ref.read(productsRemoteRepositoryProvider);
      final listId = ref.read(shoppingListOpenedIdProvider);

      Product newProduct = Product(
        name: name,
        isChecked: false,
        isArchived: false,
        categoryId: categoryId,
        lastUpdate: DateTime.now(),
      );

      final id = await repo.setProduct(newProduct);

      newProduct = newProduct.copyWith(id: id);

      ref.read(productListProvider(listId).notifier).addProduct(newProduct);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  // double _determinePositionOnList(List<ProductCategory> list) {
  //   double biggestNumber = 0;
  //   for (var e in list) {
  //     if (e.position > biggestNumber) {
  //       biggestNumber = e.position;
  //     }
  //   }
  //   return biggestNumber + 1;
  // }
}

@riverpod
AddShoppingProductUseCase addProductUseCase(AddProductUseCaseRef ref) {
  return AddShoppingProductUseCase(ref);
}
