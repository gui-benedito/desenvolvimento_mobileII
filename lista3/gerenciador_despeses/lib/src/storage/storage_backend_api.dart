import 'package:http/http.dart' as http;
import 'storage_contract.dart';

class ApiStorageBackend implements JsonStorageBackend {
  final String baseUrl = 'http://localhost:3000/expenses'; // Use 10.0.2.2 para Android Emulator

  @override
  Future<String?> readJson() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        return response.body;
      }
    } catch (e) {
      print('Erro ao carregar despesas do backend: $e');
    }
    return null;
  }

  @override
  Future<void> writeJson(String json) async {
    try {
      // No backend simplificado que fizemos, o POST aceita o item ou a lista?
      // O backend atual faz .push(req.body). 
      // Mas o Repository costuma salvar a lista toda em JSON.
      // Vou ajustar o backend para sobrescrever se enviarmos a lista toda, 
      // ou ajustar aqui para enviar apenas o novo item.
      // O Repository original provavelmente faz overwrite do arquivo todo.
      await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json,
      );
    } catch (e) {
      print('Erro ao salvar despesas no backend: $e');
    }
  }
}
