import 'package:homeasier/src/features/shopping/application/use_cases/products/get_shopping_product_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/product/product_list.dart';
import 'package:homeasier/src/features/shopping/domain/product_and_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_list.dart';
import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@Riverpod(keepAlive: true)
class ShoppingListOpenedId extends _$ShoppingListOpenedId {
  @override
  String build() {
    return "";
  }

  void change(String newValue) {
    state = newValue;
  }
}

@Riverpod(keepAlive: true)
Future<ProductAndCategory> shoppingListUI(
  ShoppingListUIRef ref,
  String listId,
) async {
  final useCase = ref.read(getShoppingListProductUseCaseProvider);
  final categories = await ref.watch(productCategoryListProvider(listId).future);
  final products = await ref.watch(productListProvider(listId).future);

  await useCase.execute(categories, products);

  return ProductAndCategory(categories: categories, products: products);
}

@riverpod
class TempProductPhoto extends _$TempProductPhoto {
  @override
  ImagePicked? build() {
    return null;
  }

  void addPhoto(ImagePicked photo) {
    state = photo;
  }
}