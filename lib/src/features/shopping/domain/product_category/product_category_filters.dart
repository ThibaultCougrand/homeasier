import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';

part 'product_category_filters.freezed.dart';

@freezed
class ProductCategoryFilters with _$ProductCategoryFilters {
  ProductCategoryFilters._();

  factory ProductCategoryFilters.getOne({
    List<ProductCategory>? list,
    required String id,
    }) = _GetOne;

    List<ProductCategory> get result {
    return when(
        getOne: (list, id) {
        list ??= [];
        return list.where((e) => e.id == id).toList();
        },
    );
    }

  static List<ProductCategory> appliFilters(
    List<ProductCategory> list,
    List<ProductCategoryFilters> filters,
  ) {
    List<ProductCategory> finalList = list;
    for (ProductCategoryFilters filter in filters) {
        finalList = filter.copyWith(list: finalList).result;
    }
    return finalList;
    }
}