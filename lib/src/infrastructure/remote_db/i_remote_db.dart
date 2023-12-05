import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_db.g.dart';

enum RequestedCollection {
  postIt,
}

abstract class IRemoteDb {
  Future<List<Map<String, dynamic>>> getDocsByUser(
    String userId,
    String collection,
  );
  Future<List<Map<String, dynamic>>> getDocsBySharedUser(
    String userId,
    String collection,
  );
  Future<List<Map<String, dynamic>>> getDocsToSubCollection(
    String collection,
    String documentId,
    String subCollection,
  );
  Future<String> setDocToCollection(
    String collection,
    Map<String, dynamic> data,
  );
  Future<String> setDocToSubCollection(
    String collection,
    String documentId,
    String subCollection,
    Map<String, dynamic> data,
  );
  Future<void> updateDocToCollection(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  );
  Future<void> updateDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
    Map<String, dynamic> data,
  );
  Future<void> deleteDocToCollection(
    String collection,
    String documentId,
  );
  Future<void> deleteDocToSubCollection(
    String collection,
    String parentDocumentId,
    String subCollection,
    String documentId,
  );
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  return MyFirestore();
}
