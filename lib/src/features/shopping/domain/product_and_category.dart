import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';

class ProductAndCategory {
  ProductAndCategory({required this.categories, required this.products});

  final List<ProductCategory> categories;
  final List<Product> products;
}
