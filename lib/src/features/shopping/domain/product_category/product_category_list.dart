import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_sorts.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_category_list.g.dart';

@Riverpod(keepAlive: true)
class ProductCategoryList extends _$ProductCategoryList {
  @override
  FutureOr<List<ProductCategory>> build(String id) {
    return init(id);
  }

  Future<List<ProductCategory>> init(String id) async {
    final categoryList = await ref
        .watch(productCategoryRemoteRepositoryProvider)
        .fetchCategories(id);
    return ProductCategorySorts.byLastUpdate(list: categoryList).result;
  }

  void addCategory(ProductCategory newCategory) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newCategory);
      state = AsyncValue.data(
        ProductCategorySorts.byLastUpdate(list: stateCopy).result,
      );
    }
  }

  void updateCategory(ProductCategory category) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy[stateCopy.indexWhere((e) => e.id == category.id)] = category;
      state = AsyncValue.data(
        ProductCategorySorts.byLastUpdate(list: stateCopy).result,
      );
    }
  }

  void deleteCategory(String id) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.removeAt(stateCopy.indexWhere((e) => e.id == id));
      state = AsyncValue.data(stateCopy);
    }
  }
}
