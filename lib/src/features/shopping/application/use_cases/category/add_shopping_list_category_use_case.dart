import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_shopping_list_category_use_case.g.dart';

class AddShoppingListCategoryUseCase {
  AddShoppingListCategoryUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name) async {
    try {
      final repo = ref.read(productCategoryRemoteRepositoryProvider);
      final listId = ref.read(shoppingListOpenedIdProvider);

      ProductCategory newCategory = ProductCategory(
        name: name,
        lastUpdate: DateTime.now(),
      );

      final id = await repo.setCategory(newCategory);

      newCategory = newCategory.copyWith(id: id);

      ref
          .read(productCategoryListProvider(listId).notifier)
          .addCategory(newCategory);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  // double _determinePositionOnList(List<ProductCategory> list) {
  //   double biggestNumber = 0;
  //   for (var e in list) {
  //     if (e.position > biggestNumber) {
  //       biggestNumber = e.position;
  //     }
  //   }
  //   return biggestNumber + 1;
  // }
}

@riverpod
AddShoppingListCategoryUseCase addShoppingListCategoryUseCase(
    AddShoppingListCategoryUseCaseRef ref) {
  return AddShoppingListCategoryUseCase(ref);
}
