import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_db.g.dart';

abstract class IRemoteDb {
  Future<dynamic> getData(String key);
  Future<void> setData(String key, Object data);
  Stream<dynamic> watchData(String key);
}

@Riverpod(keepAlive: true)
IRemoteDb remoteDb(RemoteDbRef ref) {
  // * Override this in the main method
  throw UnimplementedError();
}