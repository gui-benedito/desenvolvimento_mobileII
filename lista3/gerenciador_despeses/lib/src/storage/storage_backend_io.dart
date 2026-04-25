import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'storage_contract.dart';

JsonStorageBackend createBackend() => _FileStorageBackend();

class _FileStorageBackend implements JsonStorageBackend {
  Future<File> _resolveFile() async {
    final Directory directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}${Platform.pathSeparator}$expensesJsonStorageName');
  }

  @override
  Future<String?> readJson() async {
    final File file = await _resolveFile();
    if (!await file.exists()) {
      return null;
    }
    return file.readAsString();
  }

  @override
  Future<void> writeJson(String json) async {
    final File file = await _resolveFile();
    await file.parent.create(recursive: true);
    await file.writeAsString(json, flush: true);
  }
}
