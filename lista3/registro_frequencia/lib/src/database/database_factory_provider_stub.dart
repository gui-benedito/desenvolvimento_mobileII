import 'package:sqflite_common/sqlite_api.dart';

DatabaseFactory createFactory() {
  throw UnsupportedError('SQLite não suportado nesta plataforma.');
}

Future<String> resolvePath(String dbName) async {
  throw UnsupportedError('SQLite não suportado nesta plataforma.');
}
