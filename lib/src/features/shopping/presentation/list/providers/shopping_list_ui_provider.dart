import 'package:homeasier/src/features/shopping/application/use_cases/products/check_other_category_shopping_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/domain/product_and_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_list.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_ui_provider.g.dart';

@Riverpod(keepAlive: true)
Future<ProductAndCategory> shoppingListUI(
  ShoppingListUIRef ref,
  String listId,
) async {
  final useCase = ref.read(checkOtherCategoryShoppingUseCaseProvider);
  final categories =
      await ref.watch(productCategoryListProvider(listId).future);
  final products = await ref.watch(productListProvider(listId).future);

  await useCase.execute(categories, products);

  return ProductAndCategory(categories: categories, products: products);
}

@riverpod
Future<int> categoriesLength(CategoriesLengthRef ref, String listId) async {
  return await ref.watch(
    productCategoryListProvider(listId).selectAsync((data) => data.length),
  );
}