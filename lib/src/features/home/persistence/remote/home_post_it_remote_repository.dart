import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';
import 'package:homeasier/src/infrastructure/remote_db/query_filter.dart';

class HomePostItRemoteRepository implements IHomePostItRemoteRepository {
  HomePostItRemoteRepository(this._ref);

  final Ref _ref;
  static const String _collection = "post-its";
  static const String _subCollection = "post-it";
  String? _myParentDocId;

  @override
  Future<String> getMyParentDocId({
    List<Map<String, dynamic>>? myPostItDoc,
  }) async {
    //* Si l'ID n'a pas déjà été stocké
    if (_myParentDocId == null) {
      final user = _ref.read(authRepositoryProvider).getUser()!;

      //* Récupère le document parent du paramètre ou en DB
      myPostItDoc ??= await _ref.read(remoteDbProvider).fetchDatas(
        collection: _collection,
        filters: [
          QueryFilter(
            field: 'userID',
            operation: QueryOperation.equal,
            value: user.uid,
          ),
        ],
      );

      //* Si il existe on stoque l'ID
      if (myPostItDoc.isNotEmpty) {
        _myParentDocId = myPostItDoc.first['id'];
        //* Sinon on le créé
      } else {
        _myParentDocId = await _createDocPostItParent(user.uid);
      }
    }
    return _myParentDocId!;
  }

  @override
  Future<List<PostIt>> fetchPostIt() async {
    try {
      final allPostIt = <PostIt>[];

      final user = _ref.read(authRepositoryProvider).getUser()!;
      //* On récupère le document parent de l'utilisateur
      final myPostItDoc = await _ref.read(remoteDbProvider).fetchDatas(
        collection: _collection,
        filters: [
          QueryFilter(
            field: 'userID',
            operation: QueryOperation.equal,
            value: user.uid,
          ),
        ],
      );

      //* On lance cette fonction pour gérer la création du document si il
      //* n'existe pas et pour stoquer l'ID
      getMyParentDocId(myPostItDoc: myPostItDoc);

      //* On récupère les documents parents partagés
      final mySharedPostItDoc = await _ref.read(remoteDbProvider).fetchDatas(
        collection: _collection,
        filters: [
          QueryFilter(
            field: 'sharedWith',
            operation: QueryOperation.arrayContains,
            value: user.uid,
          ),
        ],
      );

      //* Pour chaque document parents on récupère tous les post it
      for (Map<String, dynamic> doc in myPostItDoc + mySharedPostItDoc) {
        //TODO : chercher une possible optimisation du nombre de requêtes
        final list = await _ref.read(remoteDbProvider).fetchDatas(
              collection: _collection,
              documentID: doc['id'],
              subCollection: _subCollection,
            );

        //* Et on les sérialises
        for (Map<String, dynamic> doc in list) {
          allPostIt.add(PostIt.fromJson(doc));
        }
      }

      return allPostIt;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setPostIt(PostIt postIt) async {
    try {
      //* On désérialises le post it
      final data = <String, dynamic>{
        'text': postIt.text,
        'author': postIt.author,
        'lastUpdate': postIt.lastUpdate,
      };

      //* On l'envoie en DB
      return await _ref.read(remoteDbProvider).setData(
            collection: _collection,
            documentID: postIt.parentId,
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
  Future<void> updatePostIt(PostIt postIt) async {
    try {
      //* On désérialises le post it
      final data = <String, dynamic>{
        'text': postIt.text,
        'author': postIt.author,
        'lastUpdate': postIt.lastUpdate,
      };

      //* On l'envoie en DB
      await _ref.read(remoteDbProvider).updateData(
            collection: _collection,
            parentDocumentID: postIt.parentId,
            subCollection: _subCollection,
            documentID: postIt.id,
            data: data,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deletePostIt(PostIt postIt) async {
    try {
      //* On supprime le post it en DB
      _ref.read(remoteDbProvider).deleteData(
            collection: _collection,
            parentDocumentID: postIt.parentId,
            subCollection: _subCollection,
            documentID: postIt.id,
          );
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Créer un nouveau document parent de post it
  ///
  /// Paramètres :
  /// - `uid` : Identifiant utilisateur
  ///
  /// Retour :
  /// - `Future<String>` : Identifiant du nouveau document
  Future<String> _createDocPostItParent(String uid) async {
    //* Les datas du document
    final data = <String, dynamic>{
      "userID": uid,
      "sharedWith": [],
    };

    //* On le créé en DB
    return _ref.read(remoteDbProvider).setData(
          collection: _collection,
          data: data,
        );
  }
}
