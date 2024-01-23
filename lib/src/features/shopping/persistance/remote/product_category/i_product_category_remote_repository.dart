import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/product_category_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_product_category_remote_repository.g.dart';

abstract class IProductCategoryRemoteRepository {
  Future<List<ProductCategory>> fetchCategories(String listId);
  Future<String> setCategory(ProductCategory category);
  Future<void> updateCategory(ProductCategory category);
  Future<void> deleteCategory(ProductCategory category);
}

@Riverpod(keepAlive: true)
IProductCategoryRemoteRepository productCategoryRemoteRepository(
    ProductCategoryRemoteRepositoryRef ref) {
  return ProductCategoryRemoteRepository(ref);
}
