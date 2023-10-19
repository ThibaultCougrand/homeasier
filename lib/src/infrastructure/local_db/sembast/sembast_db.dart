import 'package:flutter/foundation.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

class SembastDb implements ILocalDb {
  SembastDb(this.db);
  final Database db;
  final store = StoreRef.main();

  static Future<Database> _openDb() async {
    if (!kIsWeb) {
      final appDocDir = await getApplicationDocumentsDirectory();
      return databaseFactoryIo.openDatabase('${appDocDir.path}/homeasier.db');
    } else {
      return databaseFactoryWeb.openDatabase('homeasier.db');
    }
  }

  static Future<SembastDb> initDb() async {
    return SembastDb(await _openDb());
  }

  @override
  Future getData(String key) async {
    return await store.record(key).get(db);
  }

  @override
  Future<void> setData(String key, data) {
    // TODO: implement watchData
    throw UnimplementedError();
  }

  @override
  Stream watchData(String key) {
    // TODO: implement watchData
    throw UnimplementedError();
  }
}
