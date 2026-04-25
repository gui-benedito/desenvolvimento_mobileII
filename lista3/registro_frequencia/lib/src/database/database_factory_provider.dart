import 'package:sqflite_common/sqlite_api.dart';

import 'database_factory_provider_stub.dart'
    if (dart.library.io) 'database_factory_provider_io.dart'
    if (dart.library.html) 'database_factory_provider_web.dart';

DatabaseFactory createDatabaseFactory() => createFactory();

Future<String> resolveDatabasePath(String dbName) => resolvePath(dbName);
