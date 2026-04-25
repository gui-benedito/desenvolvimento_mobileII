import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

DatabaseFactory createFactory() {
  return databaseFactoryFfiWeb;
}

Future<String> resolvePath(String dbName) async {
  return dbName;
}
