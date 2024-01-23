import 'package:homeasier/src/features/shopping/domain/product/product.dart';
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
}