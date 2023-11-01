import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class FirestoreDb implements IRemoteDb {
  @override
  Future getData(String key) {
    // TODO: implement getData
    throw UnimplementedError();
  }

  @override
  Future<void> setData(String key, Object data) {
    // TODO: implement setData
    throw UnimplementedError();
  }

  @override
  Stream watchData(String key) {
    // TODO: implement watchData
    throw UnimplementedError();
  }

}