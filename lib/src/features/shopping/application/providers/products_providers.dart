import 'package:homeasier/src/features/shopping/domain/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_providers.g.dart';

@Riverpod()
class Products extends _$Products {
  @override
  FutureOr<List<Product>> build(String id) {
    return init(id);
  }

  // List<Product> _sortList(List<Product> list) {
  //   list.sort((a, b) => a.position.compareTo(b.position));
  //   return list;
  // }

  Future<List<Product>> init(String id) async {
    final productList =
        await ref.watch(productsRemoteRepositoryProvider).fetchProducts(id);
    return productList;
  }
}

@riverpod
class ProductsCategories extends _$ProductsCategories {
  @override
  FutureOr<List<ProductCategory>> build(String id) {
    return init(id);
  }

  Future<List<ProductCategory>> init(String id) async {
    final categoryList = await ref
        .watch(productCategoryRemoteRepositoryProvider)
        .fetchCategories(id);
    return categoryList;
  }
}
