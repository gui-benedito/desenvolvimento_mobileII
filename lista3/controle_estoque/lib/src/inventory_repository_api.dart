import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';
import 'inventory_repository.dart';

class InventoryRepositoryApi extends InventoryRepository {
  final String baseUrl = 'http://localhost:3000/inventory';

  @override
  Future<List<Product>> loadAll() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final List decoded = jsonDecode(response.body);
        return decoded.map((e) => Product.fromMap(e as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      print('Erro ao carregar estoque: $e');
    }
    return [];
  }

  @override
  Future<Product> insert(String name, int quantity) async {
    final product = Product(
      name: name.trim(),
      quantity: quantity,
    );

    try {
      final current = await loadAll();
      current.add(product);
      
      await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(current.map((e) => e.toMap()).toList()),
      );
    } catch (e) {
      print('Erro ao salvar no estoque: $e');
    }
    return product;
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
      print('Erro ao deletar do estoque: $e');
    }
  }
}
