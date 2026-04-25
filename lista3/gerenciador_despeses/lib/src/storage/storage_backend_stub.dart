import 'storage_contract.dart';

JsonStorageBackend createBackend() => _UnsupportedStorageBackend();

class _UnsupportedStorageBackend implements JsonStorageBackend {
  @override
  Future<String?> readJson() async => null;

  @override
  Future<void> writeJson(String json) async {
    throw UnsupportedError('Plataforma não suportada para persistência local.');
  }
}
