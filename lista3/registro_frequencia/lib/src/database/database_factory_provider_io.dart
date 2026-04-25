import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

DatabaseFactory createFactory() {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    return databaseFactoryFfi;
  }
  return sqflite.databaseFactory;
}

Future<String> resolvePath(String dbName) async {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    final String folder = p.join(Directory.systemTemp.path, 'registro_frequencia');
    await Directory(folder).create(recursive: true);
    return p.join(folder, dbName);
  }

  final Directory directory = await getApplicationDocumentsDirectory();
  return p.join(directory.path, dbName);
}
