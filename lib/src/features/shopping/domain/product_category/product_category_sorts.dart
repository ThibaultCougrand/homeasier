import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';

part 'product_category_sorts.freezed.dart';

@freezed
class ProductCategorySorts with _$ProductCategorySorts {
  ProductCategorySorts._();

  factory ProductCategorySorts.byLastUpdate({List<ProductCategory>? list}) = _ByLastUpdate;

    List<ProductCategory> get result {
    return when(
        byLastUpdate: (list) {
        List<ProductCategory> uList = [];
        uList.addAll(list ?? []);
        uList.sort((a, b) => a.lastUpdate.compareTo(b.lastUpdate));
        return uList;
        },
    );
    }

  static List<ProductCategory> appliSorts(
    List<ProductCategory> list,
    List<ProductCategorySorts> sorts,
  ) {
    List<ProductCategory> finalList = list;
    for (ProductCategorySorts sort in sorts) {
        finalList = sort.copyWith(list: finalList).result;
    }
    return finalList;
    }
}