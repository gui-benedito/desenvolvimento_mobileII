import 'package:shared_preferences/shared_preferences.dart';

import 'storage_contract.dart';

JsonStorageBackend createBackend() => _WebStorageBackend();

class _WebStorageBackend implements JsonStorageBackend {
  @override
  Future<String?> readJson() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(expensesJsonStorageName);
  }

  @override
  Future<void> writeJson(String json) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(expensesJsonStorageName, json);
  }
}
