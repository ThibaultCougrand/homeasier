import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/domain/product_category.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/product_category/i_product_category_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class ProductCategoryRemoteRepository
    implements IProductCategoryRemoteRepository {
  ProductCategoryRemoteRepository(this._ref);

  final Ref _ref;
  static const String _collection = "shopping";
  static const String _subCollection = "categories";

  @override
  Future<List<ProductCategory>> fetchCategories(String listId) async {
    try {
      final allProduct = <ProductCategory>[];

      final myProductDocs = await _ref.read(remoteDbProvider).fetchDatas(
            collection: _collection,
            documentID: listId,
            subCollection: _subCollection,
          );
      for (Map<String, dynamic> doc in myProductDocs) {
        allProduct.add(ProductCategory.fromJson(doc));
      }

      return allProduct;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setCategory(ProductCategory category) {
    // TODO: implement setCategory
    throw UnimplementedError();
  }

  @override
  Future<void> updateCategory(ProductCategory category) {
    // TODO: implement updateCategory
    throw UnimplementedError();
  }

  @override
  Future<void> deleteCategory(ProductCategory category) {
    // TODO: implement deleteCategory
    throw UnimplementedError();
  }
}
