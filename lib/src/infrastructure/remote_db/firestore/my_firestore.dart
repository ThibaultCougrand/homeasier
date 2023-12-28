import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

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
  Future<List<Map<String, dynamic>>> getDocsByUser(
    String userID,
    String collection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await _db
          .collection(collection)
          .where('userId', isEqualTo: userID)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(_serializeDocument(doc));
      }

      return result;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getDocsBySharedUser(
    String userID,
    String collection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await _db
          .collection(collection)
          .where('sharedWith', arrayContains: userID)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(_serializeDocument(doc));
      }

      return result;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getDocsToSubCollection(
    String collection,
    String documentID,
    String subCollection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await _db
          .collection(collection)
          .doc(documentID)
          .collection(subCollection)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        final document = _serializeDocument(doc);
        document['parentId'] = documentID;
        result.add(document);
      }

      return result;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setDocToCollection(
    String collection,
    Map<String, dynamic> data,
  ) async {
    try {
      final newDoc = await _db.collection(collection).add(data);
      return newDoc.id;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setDocToSubCollection(
    String collection,
    String documentID,
    String subCollection,
    Map<String, dynamic> data,
  ) async {
    try {
      final newDoc = await _db
          .collection(collection)
          .doc(documentID)
          .collection(subCollection)
          .add(data);
      return newDoc.id;
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateDocToCollection(
    String collection,
    String documentID,
    Map<String, dynamic> data,
  ) async {
    try {
      await _db.collection(collection).doc(documentID).set(data);
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateDocToSubCollection(
    String collection,
    String parentDocumentID,
    String subCollection,
    String documentID,
    Map<String, dynamic> data,
  ) async {
    try {
      await _db
          .collection(collection)
          .doc(parentDocumentID)
          .collection(subCollection)
          .doc(documentID)
          .set(data);
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteDocToCollection(
    String collection,
    String documentId,
  ) async {
    try {
      await _db.collection(collection).doc(documentId).delete();
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
  ) async {
    try {
      await _db
          .collection(collection)
          .doc(parentDocumentId)
          .collection(subCollection)
          .doc(documentId)
          .delete();
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
