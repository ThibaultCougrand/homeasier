import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';

part 'product_category_filters.freezed.dart';

@freezed
class ProductCategoryFilters with _$ProductCategoryFilters {
  ProductCategoryFilters._();

  factory ProductCategoryFilters.byId({
    List<ProductCategory>? list,
    required String id,
  }) = _ById;

  factory ProductCategoryFilters.byName({
    List<ProductCategory>? list,
    required String name,
  }) = _ByName;

  List<ProductCategory> get result {
    return when(
      byId: (list, id) {
        list ??= [];
        return list.where((e) => e.id == id).toList();
      },
      byName: (list, name) {
        list ??= [];
        return list.where((e) => e.name == name).toList();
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
