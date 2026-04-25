import 'package:sqflite_common/sqlite_api.dart';

import 'attendance_record.dart';
import 'database/database_factory_provider.dart';

abstract class AttendanceRepository {
  Future<List<AttendanceRecord>> loadAll();
  Future<AttendanceRecord> insert(String name);
  Future<void> delete(int id);


  factory AttendanceRepository.sqlite({DatabaseFactory? databaseFactory}) = _AttendanceRepositorySQLite;
}

class _AttendanceRepositorySQLite implements AttendanceRepository {
  _AttendanceRepositorySQLite({DatabaseFactory? databaseFactory})
      : _databaseFactory = databaseFactory ?? createDatabaseFactory();

  static const String _dbName = 'attendance.db';
  static const String _tableName = 'attendance';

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
              created_at TEXT NOT NULL
            )
          ''');
        },
      ),
    );

    _database = db;
    return db;
  }

  @override
  Future<List<AttendanceRecord>> loadAll() async {
    final Database db = await _getDatabase();
    final List<Map<String, Object?>> rows = await db.query(
      _tableName,
      orderBy: 'id DESC',
    );
    return rows.map(AttendanceRecord.fromMap).toList();
  }

  @override
  Future<AttendanceRecord> insert(String name) async {
    final Database db = await _getDatabase();
    final AttendanceRecord record = AttendanceRecord(
      name: name.trim(),
      createdAt: DateTime.now(),
    );

    final int id = await db.insert(_tableName, record.toMap());
    return record.copyWith(id: id);
  }

  @override
  Future<void> delete(int id) async {
    final Database db = await _getDatabase();
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: <Object?>[id],
    );
  }
}

