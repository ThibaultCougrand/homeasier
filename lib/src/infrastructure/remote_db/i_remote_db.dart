import 'package:homeasier/src/infrastructure/remote_db/firestore/my_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_db.g.dart';

abstract class IRemoteDb {
  Future<dynamic> getData(String key);
  Future<void> setData(String collection, String document, Map<String, dynamic> data);
  Stream<dynamic> watchData(String key);
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  return MyFirestore();
}
