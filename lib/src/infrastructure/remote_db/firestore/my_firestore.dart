import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class MyFirestore implements IRemoteDb {
  MyFirestore() {
    db = FirebaseFirestore.instance;
  }

  late FirebaseFirestore db;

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
    String userId,
    String collection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await db
          .collection(collection)
          .where('userId', isEqualTo: userId)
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
    String userId,
    String collection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await db
          .collection(collection)
          .where('sharedWith', arrayContains: userId)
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
    String documentId,
    String subCollection,
  ) async {
    try {
      final result = <Map<String, dynamic>>[];

      final snapshot = await db
          .collection(collection)
          .doc(documentId)
          .collection(subCollection)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        final document = _serializeDocument(doc);
        document['parentId'] = documentId;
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
      final newDoc = await db.collection(collection).add(data);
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
    String documentId,
    String subCollection,
    Map<String, dynamic> data,
  ) async {
    try {
      final newDoc = await db
          .collection(collection)
          .doc(documentId)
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
    String documentId,
    Map<String, dynamic> data,
  ) async {
    try {
      await db.collection(collection).doc(documentId).set(data);
    } on FirebaseException catch (e) {
      throw e.toRemoteDbException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updateDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
    Map<String, dynamic> data,
  ) async {
    try {
      await db
          .collection(collection)
          .doc(parentDocumentId)
          .collection(subCollection)
          .doc(documentId)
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
      await db.collection(collection).doc(documentId).delete();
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
      await db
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
