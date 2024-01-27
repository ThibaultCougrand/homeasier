import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/use_cases/category/add_shopping_list_category_use_case.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';

import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_shopping_product_use_case.g.dart';

class GetShoppingProductUseCase {
  GetShoppingProductUseCase(this.ref);

  final Ref ref;
  final String _otherName = "Autre".hardcoded;

  Future<void> execute(
    List<ProductCategory> categories,
    List<Product> products,
  ) async {
    try {
      final otherCategory = searchOtherCategory(categories);
      if (otherCategory == null) {
        await ref
            .read(addShoppingListCategoryUseCaseProvider)
            .execute(_otherName);
      }
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  ProductCategory? searchOtherCategory(List<ProductCategory> categories) {
    final resultSearch = categories.where((e) => e.name == _otherName);
    if (resultSearch.isNotEmpty) {
      return resultSearch.first;
    }
    return null;
  }
}

@riverpod
GetShoppingProductUseCase getShoppingListProductUseCase(
    GetShoppingListProductUseCaseRef ref) {
  return GetShoppingProductUseCase(ref);
}
