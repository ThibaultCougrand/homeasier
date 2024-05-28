import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';

part 'product_sorts.freezed.dart';

@freezed
class ProductSorts with _$ProductSorts {
  ProductSorts._();

  factory ProductSorts.byLastUpdate({List<Product>? list}) = _ByLastUpdate;
  factory ProductSorts.byIsChecked({List<Product>? list}) = _ByIsChecked;

  List<Product> get result {
    return when(
      byLastUpdate: (list) {
        List<Product> uList = [];
        uList.addAll(list ?? []);
        uList.sort((a, b) => b.lastUpdate.compareTo(a.lastUpdate));
        return uList;
      },
      byIsChecked: (list) {
        List<Product> uList = [];
        uList.addAll(list ?? []);
        var checked = uList.where((e) => e.isChecked).toList();
        var notChecked = uList.where((e) => !e.isChecked).toList();
        checked = ProductSorts.byLastUpdate(list: checked).result;
        notChecked = ProductSorts.byLastUpdate(list: notChecked).result;
        return [...notChecked, ...checked];
      },
    );
  }

  static List<Product> appliSorts(
    List<Product> list,
    List<ProductSorts> sorts,
  ) {
    List<Product> finalList = list;
    for (ProductSorts sort in sorts) {
      finalList = sort.copyWith(list: finalList).result;
    }
    return finalList;
  }
}
