import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class MyFirestore implements IRemoteDb {
  @override
  Future getData(String key) {
    // TODO: implement getData
    throw UnimplementedError();
  }

  @override
  Future<void> setData(
    String collection,
    String document,
    Map<String, dynamic> data,
  ) async {
    final doc = FirebaseFirestore.instance.collection(collection).doc(document);
    await doc.set(data);
  }

  @override
  Stream watchData(String key) {
    // TODO: implement watchData
    throw UnimplementedError();
  }
}
