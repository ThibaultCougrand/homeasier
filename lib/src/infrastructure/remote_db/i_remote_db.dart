import 'package:homeasier/src/infrastructure/remote_db/firestore/app_document.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_db.g.dart';

enum RequestedCollection {
  postIt,
}

abstract class IRemoteDb {
  Future<List<AppDocument>> getDocsByUser(String userId, String collection);
  Future<List<AppDocument>> getDocsBySharedUser(
      String userId, String collection);
  Future<List<AppDocument>> getDocsToSubCollection(
      String collection, String documentId, String subCollection);
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  return MyFirestore();
}
