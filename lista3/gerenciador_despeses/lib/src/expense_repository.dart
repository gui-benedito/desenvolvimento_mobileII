import 'dart:convert';

import 'expense.dart';
import 'storage/storage_backend.dart';
import 'storage/storage_contract.dart';

class ExpenseRepository {
  ExpenseRepository({JsonStorageBackend? backend})
      : _backend = backend ?? createJsonStorageBackend();

  final JsonStorageBackend _backend;

  Future<List<Expense>> loadAll() async {
    final String? raw = await _backend.readJson();
    if (raw == null || raw.trim().isEmpty) {
      return <Expense>[];
    }

    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is! List) {
        return <Expense>[];
      }

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Expense.fromJson)
          .toList();
    } on FormatException {
      return <Expense>[];
    }
  }

  Future<void> saveAll(List<Expense> expenses) async {
    final List<Map<String, dynamic>> jsonList = expenses
        .map((Expense expense) => expense.toJson())
        .toList();
    await _backend.writeJson(jsonEncode(jsonList));
  }
}
