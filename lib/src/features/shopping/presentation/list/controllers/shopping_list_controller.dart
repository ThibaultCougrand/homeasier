import 'package:homeasier/src/features/shopping/application/use_cases/category/add_shopping_list_category_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/category/delete_shopping_list_category_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/category/update_shopping_list_category_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/add_shopping_product_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/check_shopping_product_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/delete_shopping_product_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/pick_photo_shopping_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/take_photo_shopping_use_case.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/products/update_shopping_product_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_controller.g.dart';

@riverpod
class ShoppingListController extends _$ShoppingListController {
  @override
  FutureOr<void> build() {}

  Future<bool> addCategory(String name) async {
    final useCase = ref.read(addShoppingListCategoryUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() => useCase.execute(name));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<bool> updateCategory(
    String name,
    String note,
    ProductCategory category,
  ) async {
    final useCase = ref.read(updateShoppingListCategoryUseCaseProvider);
    state = const AsyncValue.loading();
    final result =
        await AsyncValue.guard(() => useCase.execute(name, note, category));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<bool> deleteCategory(ProductCategory category) async {
    final useCase = ref.read(deleteShoppingListCategoryUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() => useCase.execute(category));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<bool> addProduct(String name, String categoryId) async {
    final useCase = ref.read(addProductUseCaseProvider);
    state = const AsyncValue.loading();
    final result =
        await AsyncValue.guard(() => useCase.execute(name, categoryId));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<bool> updateProduct(
    String name,
    String categoryId,
    String note,
    // Photo
    Product product,
  ) async {
    final useCase = ref.read(updateShoppingProductUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(
        () => useCase.execute(name, categoryId, note, product));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<void> checkProduct(Product product) async {
    final useCase = ref.read(checkShoppingProductUseCaseProvider);
    state = await AsyncValue.guard(() => useCase.execute(product));
  }

  Future<bool> deleteProduct(Product product) async {
    final useCase = ref.read(deleteShoppingProductUseCaseProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() => useCase.execute(product));
    if (result.hasError) {
      state = AsyncError(result.error!, result.stackTrace!);
      return false;
    } else {
      state = const AsyncData(null);
      return true;
    }
  }

  Future<void> takePhoto() async {
    final useCase = ref.read(takePhotoShoppingUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute());
  }

  Future<void> pickPhoto() async {
    final useCase = ref.read(pickPhotoShoppingUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute());
  }
}
