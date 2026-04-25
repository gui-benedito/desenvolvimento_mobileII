const String profileJsonStorageName = 'user_profile.json';

abstract class JsonStorageBackend {
  Future<String?> readJson();

  Future<void> writeJson(String json);
}
