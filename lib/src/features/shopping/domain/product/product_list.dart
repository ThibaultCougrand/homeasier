import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_sorts.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_list.g.dart';

@Riverpod(keepAlive: true)
class ProductList extends _$ProductList {
  @override
  FutureOr<List<Product>> build(String id) {
    return init(id);
  }

  Future<List<Product>> init(String id) async {
    final productList =
        await ref.watch(productsRemoteRepositoryProvider).fetchProducts(id);
    return productList;
  }

  void addProduct(Product newProduct) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newProduct);
      state = AsyncValue.data(
        ProductSorts.byLastUpdate(list: stateCopy).result,
      );
    }
  }

  void updateProduct(Product product) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy[stateCopy.indexWhere((e) => e.id == product.id)] = product;
      state = AsyncValue.data(
        ProductSorts.byLastUpdate(list: stateCopy).result,
      );
    }
  }

  void deleteProduct(String id) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.removeAt(stateCopy.indexWhere((e) => e.id == id));
      state = AsyncValue.data(stateCopy);
    }
  }
}
