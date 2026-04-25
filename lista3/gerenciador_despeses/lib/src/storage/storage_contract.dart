const String expensesJsonStorageName = 'expenses.json';

abstract class JsonStorageBackend {
  Future<String?> readJson();

  Future<void> writeJson(String json);
}
