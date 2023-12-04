import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/app_document.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class MyFirestore implements IRemoteDb {
  @override
  Future<List<AppDocument>> getDocsByUser(
      String userId, String collection) async {
    try {
      final result = <AppDocument>[];

      final snapshot = await FirebaseFirestore.instance
          .collection(collection)
          .where('userId', isEqualTo: userId)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(AppDocument(doc.id, doc.data() as Map<String, dynamic>));
      }

      return result;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<List<AppDocument>> getDocsBySharedUser(String userId, String collection) async {
    try {
      final result = <AppDocument>[];

      final snapshot = await FirebaseFirestore.instance
          .collection(collection)
          .where('sharedWith', arrayContains: userId)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(AppDocument(doc.id, doc.data() as Map<String, dynamic>));
      }

      return result;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<List<AppDocument>> getDocsToSubCollection(
      String collection, String documentId, String subCollection) async {
    try {
      final result = <AppDocument>[];

      final snapshot = await FirebaseFirestore.instance
          .collection(collection)
          .doc(documentId)
          .collection(subCollection)
          .get();

      for (DocumentSnapshot doc in snapshot.docs) {
        result.add(AppDocument(doc.id, doc.data() as Map<String, dynamic>));
      }

      return result;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
