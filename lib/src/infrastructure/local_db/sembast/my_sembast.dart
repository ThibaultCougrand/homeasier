import 'package:flutter/foundation.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

class MySembast implements ILocalDb {
  MySembast(this.db);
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

  static Future<MySembast> initDb() async {
    return MySembast(await _openDb());
  }

  @override
  Future getData(String key) async {
    try {
      return await store.record(key).get(db);
    } catch(e) {
      throw AppException.unknownError();
    }
    
  }

  @override
  Future<void> setData(String key, data) {
    try {
      return store.record(key).put(db, data);
    } catch(e) {
      throw AppException.unknownError();
    }
  }

  @override
  Stream watchData(String key) {
    try {
      return store.record(key).onSnapshot(db);
    } catch(e) {
      throw AppException.unknownError();
    }
  }
}
