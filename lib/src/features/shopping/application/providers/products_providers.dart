import 'package:homeasier/src/features/shopping/domain/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_providers.g.dart';

@Riverpod(keepAlive: true)
class Products extends _$Products {
  @override
  FutureOr<List<Product>> build(String id) {
    return init(id);
  }

  List<Product> _sortList(List<Product> list) {
    list.sort((a, b) => a.lastUpdate.compareTo(b.lastUpdate));
    return list;
  }

  Future<List<Product>> init(String id) async {
    final productList =
        await ref.watch(productsRemoteRepositoryProvider).fetchProducts(id);
    return productList;
  }
}

@Riverpod(keepAlive: true)
class ProductsCategories extends _$ProductsCategories {
  @override
  FutureOr<List<ProductCategory>> build(String id) {
    return init(id);
  }

  List<ProductCategory> _sortList(List<ProductCategory> list) {
    list.sort((a, b) => a.lastUpdate.compareTo(b.lastUpdate));
    return list;
  }

  Future<List<ProductCategory>> init(String id) async {
    final categoryList = await ref
        .watch(productCategoryRemoteRepositoryProvider)
        .fetchCategories(id);
    return categoryList;
  }

  void addCategory(ProductCategory newCategory) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newCategory);
      state = AsyncValue.data(stateCopy);
      _sortList(state.value!);
    }
  }
}
