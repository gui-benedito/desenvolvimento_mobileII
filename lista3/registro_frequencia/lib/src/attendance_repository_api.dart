import 'dart:convert';
import 'package:http/http.dart' as http;
import 'attendance_record.dart';
import 'attendance_repository.dart';

class AttendanceRepositoryApi implements AttendanceRepository {
  final String baseUrl = 'http://localhost:3000/frequency';

  @override
  Future<List<AttendanceRecord>> loadAll() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final List decoded = jsonDecode(response.body);
        return decoded.map((e) => AttendanceRecord.fromMap(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      print('Erro ao carregar frequência: $e');
    }
    return [];
  }

  @override
  Future<AttendanceRecord> insert(String name) async {
    final record = AttendanceRecord(
      name: name.trim(),
      createdAt: DateTime.now(),
    );

    try {
      // No backend simplificado, o POST sobrescreve a lista.
      // Então precisamos buscar a lista, adicionar e salvar.
      // OU ajustar o backend para aceitar um POST de um único item (append).
      // Vamos assumir que o Flutter gerencia a lista e envia para o backend.
      final current = await loadAll();
      current.add(record);
      
      await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(current.map((e) => e.toMap()).toList()),
      );
    } catch (e) {
      print('Erro ao salvar frequência: $e');
    }
    return record;
  }

  @override
  Future<void> delete(int id) async {
    try {
      final current = await loadAll();
      current.removeWhere((element) => element.id == id);
      
      await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(current.map((e) => e.toMap()).toList()),
      );
    } catch (e) {
      print('Erro ao deletar frequência: $e');
    }
  }
}
