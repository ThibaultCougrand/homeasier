import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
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
  Future<String> setCategory(ProductCategory category) async {
    try {
      //* On désérialises la
      final data = <String, dynamic>{
        'name': category.name,
        //'position': category.position,
        'lastUpdate': category.lastUpdate,
        'note': category.note,
      };

      //* On l'envoie en DB
      return await _ref.read(remoteDbProvider).setData(
            collection: _collection,
            documentID: _ref.read(shoppingListOpenedIdProvider),
            subCollection: _subCollection,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateCategory(ProductCategory category) async {
    try {
      //* On désérialises la liste de course
      final data = <String, dynamic>{
        'name': category.name,
        'note': category.note,
        //'position': category.position,
        'lastUpdate': category.lastUpdate,
      };

      //* On l'envoie en DB
      await _ref.read(remoteDbProvider).updateData(
            collection: _collection,
            parentDocumentID: _ref.read(shoppingListOpenedIdProvider),
            subCollection: _subCollection,
            documentID: category.id,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteCategory(ProductCategory category) async {
    try {
      await _ref.read(remoteDbProvider).deleteData(
            collection: _collection,
            parentDocumentID: _ref.read(shoppingListOpenedIdProvider),
            subCollection: _subCollection,
            documentID: category.id,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
