import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/i_shopping_list_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';
import 'package:homeasier/src/infrastructure/remote_db/query_filter.dart';

class ShoppingListRemoteRepository implements IShoppingListRemoteRepository {
  ShoppingListRemoteRepository(this._ref);

  final Ref _ref;
  static const String _collection = "shopping";

  @override
  Future<List<ShoppingList>> fetchShoppingList() async {
    try {
      final allShoppingList = <ShoppingList>[];

      final user = _ref.read(authRepositoryProvider).getUser()!;
      //* On récupère les listes de courses de l'utilisateur
      final myShoppingListDocs = await _ref.read(remoteDbProvider).fetchDatas(
        collection: _collection,
        filters: [
          QueryFilter(
            field: 'userID',
            operation: QueryOperation.equal,
            value: user.uid,
          ),
        ],
      );

      //* On récupère les listes de courses partagés
      final mySharedShoppingListDocs =
          await _ref.read(remoteDbProvider).fetchDatas(
        collection: _collection,
        filters: [
          QueryFilter(
            field: 'sharedWith',
            operation: QueryOperation.arrayContains,
            value: user.uid,
          ),
        ],
      );

      //* On sérialise toutes les listes de courses
      for (Map<String, dynamic> doc
          in myShoppingListDocs + mySharedShoppingListDocs) {
        allShoppingList.add(ShoppingList.fromJson(doc));
      }

      return allShoppingList;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setShoppingList(ShoppingList list) async {
    try {
      //* On désérialises la liste de course
      final data = <String, dynamic>{
        'name': list.name,
        'position': list.position,
        'lastUpdate': list.lastUpdate,
        'userID': list.userID,
        'sharedWith': list.sharedWith,
      };

      //* On l'envoie en DB
      return await _ref.read(remoteDbProvider).setData(
            collection: _collection,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateShoppingList(ShoppingList list) async {
    try {
      //* On désérialises la liste de course
      final data = <String, dynamic>{
        'name': list.name,
        'position': list.position,
        'lastUpdate': list.lastUpdate,
        'sharedWith': list.sharedWith,
        'userID': list.userID,
      };

      //* On l'envoie en DB
      await _ref.read(remoteDbProvider).updateData(
            collection: _collection,
            parentDocumentID: list.id,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteShoppingList(ShoppingList list) async {
    try {
      await _ref.read(remoteDbProvider).deleteData(
            collection: _collection,
            parentDocumentID: list.id,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
