import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/category/add_shopping_list_category_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'check_other_category_shopping_use_case.g.dart';

class CheckOtherCategoryShoppingUseCase {
  CheckOtherCategoryShoppingUseCase(this.ref);

  final Ref ref;

  Future<void> execute(
    List<ProductCategory> categories,
    List<Product> products,
  ) async {
    try {
      final otherCategory = searchOtherCategory(categories);
      if (otherCategory == null) {
        await ref
            .read(addShoppingListCategoryUseCaseProvider)
            .execute(ProductCategory.otherCategoryName);
      }
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  ProductCategory? searchOtherCategory(List<ProductCategory> categories) {
    final resultSearch =
        categories.where((e) => e.name == ProductCategory.otherCategoryName);
    if (resultSearch.isNotEmpty) {
      return resultSearch.first;
    }
    return null;
  }
}

@riverpod
CheckOtherCategoryShoppingUseCase checkOtherCategoryShoppingUseCase(
    CheckOtherCategoryShoppingUseCaseRef ref) {
  return CheckOtherCategoryShoppingUseCase(ref);
}
