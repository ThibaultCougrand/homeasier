import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';

part 'product_filters.freezed.dart';

@freezed
class ProductFilters with _$ProductFilters {
  ProductFilters._();

  factory ProductFilters.getOne({
    List<Product>? list,
    required String id,
  }) = _GetOne;
  factory ProductFilters.byCategoryId({
    List<Product>? list,
    required String id,
  }) = _ByCategoryId;
  factory ProductFilters.byChecked({
    List<Product>? list,
    required bool flag,
  }) = _ByChecked;
  factory ProductFilters.byArchived({
    List<Product>? list,
    required bool flag,
  }) = _ByArchived;

  List<Product> get result {
    return when(
      getOne: (list, id) {
        list ??= [];
        return list.where((e) => e.id == id).toList();
      },
      byCategoryId: (list, id) {
        list ??= [];
        return list.where((e) => e.categoryId == id).toList();
      },
      byChecked: (list, flag) {
        list ??= [];
        return list.where((e) => e.isChecked == flag).toList();
      },
      byArchived: (list, flag) {
        list ??= [];
        return list.where((e) => e.isArchived == flag).toList();
      },
    );
  }

  static List<Product> appliFilters({
    required List<Product> list,
    required List<ProductFilters> filters,
  }) {
    List<Product> finalList = list;
    for (ProductFilters filter in filters) {
      finalList = filter.copyWith(list: finalList).result;
    }
    return finalList;
  }
}
