import 'dart:convert';

import 'user_profile.dart';
import 'storage/storage_backend.dart';
import 'storage/storage_contract.dart';

class UserProfileRepository {
  UserProfileRepository({JsonStorageBackend? backend})
    : _backend = backend ?? createJsonStorageBackend();

  final JsonStorageBackend _backend;

  Future<UserProfile> load() async {
    final String? rawJson = await _backend.readJson();
    if (rawJson == null || rawJson.trim().isEmpty) {
      return UserProfile.empty;
    }

    try {
      final Object? decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic>) {
        return UserProfile.empty;
      }
      return UserProfile.fromJson(decoded);
    } on FormatException {
      return UserProfile.empty;
    }
  }

  Future<void> save(UserProfile profile) async {
    final String encoded = jsonEncode(profile.toJson());
    await _backend.writeJson(encoded);
  }
}
