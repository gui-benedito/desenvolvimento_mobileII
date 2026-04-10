import 'package:flutter/material.dart';

void main() {
  runApp(const ListaComprasApp());
}

class ListaComprasApp extends StatelessWidget {
  const ListaComprasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Compras',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const ListaComprasHome(),
    );
  }
}

class ItemCompra {
  String nome;
  bool isComprado;

  ItemCompra({required this.nome, this.isComprado = false});
}

class ListaComprasHome extends StatefulWidget {
  const ListaComprasHome({super.key});

  @override
  State<ListaComprasHome> createState() => _ListaComprasHomeState();
}

class _ListaComprasHomeState extends State<ListaComprasHome> {
  final TextEditingController _itemController = TextEditingController();
  final List<ItemCompra> _listaItens = [];

  void _adicionarItem() {
    final String nome = _itemController.text.trim();
    if (nome.isNotEmpty) {
      setState(() {
        _listaItens.add(ItemCompra(nome: nome));
      });
      _itemController.clear();
      FocusScope.of(context).unfocus(); // Ocultar o teclado
    }
  }

  void _removerItem(int index) {
    setState(() {
      _listaItens.removeAt(index);
    });
  }

  void _alternarComprado(int index, bool? valor) {
    if (valor != null) {
      setState(() {
        _listaItens[index].isComprado = valor;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Compras'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      labelText: 'Adicionar novo item',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.shopping_cart),
                    ),
                    onSubmitted: (_) => _adicionarItem(),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _adicionarItem,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _listaItens.isEmpty
                  ? const Center(
                      child: Text(
                        'A lista está vazia.\nAdicione itens acima!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _listaItens.length,
                      itemBuilder: (context, index) {
                        final item = _listaItens[index];
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: Checkbox(
                              value: item.isComprado,
                              onChanged: (bool? valor) => _alternarComprado(index, valor),
                            ),
                            title: Text(
                              item.nome,
                              style: TextStyle(
                                fontSize: 18,
                                decoration: item.isComprado
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: item.isComprado ? Colors.grey : Colors.black87,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () => _removerItem(index),
                              tooltip: 'Remover',
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }
}
