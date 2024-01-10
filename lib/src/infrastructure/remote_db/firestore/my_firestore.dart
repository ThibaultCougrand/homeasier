import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/firestore_query_mapper.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';
import 'package:homeasier/src/infrastructure/remote_db/query_filter.dart';

class MyFirestore implements IRemoteDb {
  MyFirestore() {
    _db = FirebaseFirestore.instance;
  }

  late FirebaseFirestore _db;

  /// Méthode pour adapter le format des documents Firestore (DocumentSnapshot)
  /// à un format adapté à Flutter (Map<String, dynamic>) avec au passage une
  /// conversion des Timestamp en DateTime.
  ///
  /// Paramètres :
  /// - `doc`: Document format Firestore
  ///
  /// Retour :
  /// - `Map<String, dynamic>` : Document sérialisé
  Map<String, dynamic> _serializeDocument(DocumentSnapshot doc) {
    final document = <String, dynamic>{};
    document['id'] = doc.id;
    (doc.data() as Map<String, dynamic>).forEach((key, value) {
      if (value is Timestamp) {
        document[key] = value.toDate().toString();
      } else {
        document[key] = value;
      }
    });
    return document;
  }

  @override
  Future<List<Map<String, dynamic>>> fetchDatas({
    required String collection,
    String? documentID,
    String? subCollection,
    List<QueryFilter>? filters,
  }) async {
    assert(
      (documentID == null && subCollection == null) ||
          (documentID != null && subCollection != null),
      "documentID et subCollection doivent être non-null ou null ensemble.",
    );
    try {
      Query query;

      // Construire la requête de base pour la collection ou la sous-collection
      if (documentID == null) {
        // Requête sur une collection principale
        query = _db.collection(collection);
      } else {
        // Requête sur une sous-collection
        query = _db
            .collection(collection)
            .doc(documentID)
            .collection(subCollection!);
      }

      // Appliquer les filtres à la requête existante
      if (filters != null) {
        query = FirestoreQueryMapper.applyFilters(query, filters);
      }

      final snapshot = await query.get();
      final results =
          snapshot.docs.map((doc) => _serializeDocument(doc)).toList();

      if (documentID != null) {
        // Ajoutez l'ID parent si c'est une sous-collection
        for (var document in results) {
          document['parentId'] = documentID;
        }
      }

      return results;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setData({
    required String collection,
    String? documentID,
    String? subCollection,
    required Map<String, dynamic> data,
  }) async {
    assert(
      (documentID == null && subCollection == null) ||
          (documentID != null && subCollection != null),
      "documentID et subCollection doivent être non-null ou null ensemble.",
    );
    try {
      DocumentReference<Map<String, dynamic>> newDoc;
      if (documentID == null) {
        newDoc = await _db.collection(collection).add(data);
      } else {
        newDoc = await _db
            .collection(collection)
            .doc(documentID)
            .collection(subCollection!)
            .add(data);
      }
      return newDoc.id;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateData({
    required String collection,
    required String parentDocumentID,
    String? subCollection,
    String? documentID,
    required Map<String, dynamic> data,
  }) async {
    assert(
      (documentID == null && subCollection == null) ||
          (documentID != null && subCollection != null),
      "documentID et subCollection doivent être non-null ou null ensemble.",
    );
    try {
      if (subCollection == null) {
        await _db.collection(collection).doc(parentDocumentID).update(data);
      } else {
        await _db
            .collection(collection)
            .doc(parentDocumentID)
            .collection(subCollection)
            .doc(documentID)
            .update(data);
      }
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteData({
    required String collection,
    required String parentDocumentID,
    String? subCollection,
    String? documentID,
  }) async {
    assert(
      (documentID == null && subCollection == null) ||
          (documentID != null && subCollection != null),
      "documentID et subCollection doivent être non-null ou null ensemble.",
    );
    try {
      if (subCollection == null) {
        await _db.collection(collection).doc(parentDocumentID).delete();
      } else {
        await _db
            .collection(collection)
            .doc(parentDocumentID)
            .collection(subCollection)
            .doc(documentID)
            .delete();
      }
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
