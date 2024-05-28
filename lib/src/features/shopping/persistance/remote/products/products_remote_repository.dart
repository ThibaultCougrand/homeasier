import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/i_products_remote_repository.dart';
import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';
import 'package:homeasier/src/infrastructure/storage/i_storage.dart';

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
      for (Map<String, dynamic> doc in myProductDocs) {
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
  Future<String> setProduct(Product product) async {
    try {
      //* On désérialises la
      final data = <String, dynamic>{
        'name': product.name,
        'isChecked': product.isChecked,
        'isArchived': product.isArchived,
        'categoryId': product.categoryId,
        //'position': category.position,
        'lastUpdate': product.lastUpdate,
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
  Future<void> updateProduct(Product product) async {
    try {
      //* On désérialises la liste de course
      final data = <String, dynamic>{
        'name': product.name,
        'categoryId': product.categoryId,
        'note': product.note,
        'photo': product.photo,
        'isChecked': product.isChecked,
        //'isArchived': product.isArchived,
        //'position': category.position,
        'lastUpdate': product.lastUpdate,
      };

      //* On l'envoie en DB
      await _ref.read(remoteDbProvider).updateData(
            collection: _collection,
            parentDocumentID: _ref.read(shoppingListOpenedIdProvider),
            subCollection: _subCollection,
            documentID: product.id,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteProduct(Product product) async {
    try {
      await _ref.read(remoteDbProvider).deleteData(
            collection: _collection,
            parentDocumentID: _ref.read(shoppingListOpenedIdProvider),
            subCollection: _subCollection,
            documentID: product.id,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
    throw UnimplementedError();
  }

  @override
  Future<String> setPhoto(
    String listId,
    Product product,
    ImagePicked image,
  ) async {
    try {
      return await _ref.read(storageProvider).setImage(
            "/shopping/$listId/${product.name}.${image.extention}",
            image.file,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deletePhoto() {
    // TODO: implement deletePhoto
    try {} on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
    throw UnimplementedError();
  }
}
