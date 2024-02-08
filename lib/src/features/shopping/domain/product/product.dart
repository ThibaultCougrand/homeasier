import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
class Product with _$Product {

  factory Product({
    @Default("") String id,
    required String name,
    required bool isChecked,
    required bool isArchived,
    required String categoryId,
    String? note,
    @Default("") String photo,
    required DateTime lastUpdate,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}