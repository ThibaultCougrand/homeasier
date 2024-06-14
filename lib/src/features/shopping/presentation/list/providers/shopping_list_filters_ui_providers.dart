import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_filters.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_filters.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/presentation/list/providers/shopping_list_ui_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_filters_ui_providers.g.dart';

@riverpod
ShoppingList? getOneList(GetOneListRef ref, String listID) {
  final shoppingListList = ref.watch(shoppingListListProvider);
  if (shoppingListList.hasValue) {
    return ShoppingListFilters.getOne(
      list: shoppingListList.value!,
      id: listID,
    ).result.first;
  }
  return null;
}

@riverpod
ProductCategory getOneCategory(
    GetOneCategoryRef ref, int index, String listID) {
  return ref.watch(shoppingListUIProvider(listID)
      .select((value) => value.value!.categories[index]));
}

@riverpod
int getNotifProductChecked(
  GetNotifProductCheckedRef ref,
  String categoryId,
  String listID,
) {
  final productList = ref.watch(productListProvider(listID).select((value) =>
      value.value!.where((e) => e.categoryId == categoryId).toList()));
  return ProductFilters.byChecked(
    flag: false,
    list: productList,
  ).result.length;
}

@riverpod
int productsLength(ProductsLengthRef ref, String categoryId, String listID) {
  return ref.watch(
    productListProvider(listID).select(
      (data) => data.value!.where((e) => e.categoryId == categoryId).length,
    ),
  );
}

@riverpod
Product getOneProduct(
    GetOneProductRef ref, int index, String categoryId, String listID) {
  return ref.watch(
    productListProvider(listID).select(
      (data) =>
          data.value!.where((e) => e.categoryId == categoryId).toList()[index],
    ),
  );
}
