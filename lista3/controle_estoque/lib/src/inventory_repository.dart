import 'package:sqflite_common/sqlite_api.dart';

import 'product.dart';
import 'database/database_factory_provider.dart';

class InventoryRepository {
  InventoryRepository({DatabaseFactory? databaseFactory})
      : _databaseFactory = databaseFactory ?? createDatabaseFactory();

  static const String _dbName = 'inventory.db';
  static const String _tableName = 'products';

  final DatabaseFactory _databaseFactory;
  Database? _database;

  Future<Database> _getDatabase() async {
    final Database? current = _database;
    if (current != null) {
      return current;
    }

    final String path = await resolveDatabasePath(_dbName);
    final Database db = await _databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (Database db, int version) async {
          await db.execute('''
            CREATE TABLE $_tableName (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              quantity INTEGER NOT NULL
            )
          ''');
        },
      ),
    );

    _database = db;
    return db;
  }

  Future<List<Product>> loadAll() async {
    final Database db = await _getDatabase();
    final List<Map<String, Object?>> rows = await db.query(
      _tableName,
      orderBy: 'id DESC',
    );
    return rows.map(Product.fromMap).toList();
  }

  Future<Product> insert(String name, int quantity) async {
    final Database db = await _getDatabase();
    final Product product = Product(
      name: name.trim(),
      quantity: quantity,
    );

    final int id = await db.insert(_tableName, product.toMap());
    return product.copyWith(id: id);
  }

  Future<void> delete(int id) async {
    final Database db = await _getDatabase();
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: <Object?>[id],
    );
  }
}
