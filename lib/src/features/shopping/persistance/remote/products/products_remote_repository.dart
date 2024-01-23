import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class ProductsRemoteRepository implements IProductsRemoteRepository {
  ProductsRemoteRepository(this._ref);

  final Ref _ref;
  static const String _collection = "shopping";
  static const String _subCollection = "products";

  @override
  Future<List<Product>> fetchProducts(String listId) async {
    try {
      final allProduct = <Product>[];

      final myProductDocs = await _ref.read(remoteDbProvider).fetchDatas(
            collection: _collection,
            documentID: listId,
            subCollection: _subCollection,
          );
      for (Map<String, dynamic> doc
          in myProductDocs) {
        allProduct.add(Product.fromJson(doc));
      }

      return allProduct;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setProduct(Product product) {
    // TODO: implement setProduct
    throw UnimplementedError();
  }

  @override
  Future<void> updateProduct(Product product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }

  @override
  Future<void> deleteProduct(Product product) {
    // TODO: implement deleteProduct
    throw UnimplementedError();
  }
}
