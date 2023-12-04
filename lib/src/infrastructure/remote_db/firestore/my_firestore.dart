import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class MyFirestore implements IRemoteDb {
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

      final snapshot = await FirebaseFirestore.instance
          .collection(collection)
          .where('userId', isEqualTo: userId)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(_serializeDocument(doc));
      }

      return result;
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

      final snapshot = await FirebaseFirestore.instance
          .collection(collection)
          .where('sharedWith', arrayContains: userId)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(_serializeDocument(doc));
      }

      return result;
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

      final snapshot = await FirebaseFirestore.instance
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
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
