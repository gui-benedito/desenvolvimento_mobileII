import 'dart:convert';
import 'package:http/http.dart' as http;
import 'storage_contract.dart';

class ApiStorageBackend implements JsonStorageBackend {
  final String baseUrl = 'http://localhost:3000/profile'; // Use 10.0.2.2 para Android Emulator

  @override
  Future<String?> readJson() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        return response.body;
      }
    } catch (e) {
      print('Erro ao carregar do backend: $e');
    }
    return null;
  }

  @override
  Future<void> writeJson(String json) async {
    try {
      await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json,
      );
    } catch (e) {
      print('Erro ao salvar no backend: $e');
    }
  }
}
