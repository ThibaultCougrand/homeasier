import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'product_category.freezed.dart';
part 'product_category.g.dart';

@freezed
class ProductCategory with _$ProductCategory {
  static String otherCategoryName = "Autres".hardcoded;
  
  factory ProductCategory({
    @Default("") String id,
    required String name,
    String? note,
    required DateTime lastUpdate,
  }) = _Category;

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);
}