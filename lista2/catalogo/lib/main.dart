import 'package:flutter/material.dart';

void main() {
  runApp(const CatalogoApp());
}

class CatalogoApp extends StatelessWidget {
  const CatalogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Produtos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const CatalogoScreen(),
    );
  }
}

class CatalogoScreen extends StatelessWidget {
  const CatalogoScreen({super.key});

  // Listas de produtos simuladas
  final List<String> eletronicos = const [
    'Smartphone', 'Notebook', 'Tablet', 'Smartwatch', 'Fone de Ouvido Bluetooth', 'Câmera Digital'
  ];

  final List<String> roupas = const [
    'Camiseta Básica', 'Calça Jeans', 'Jaqueta de Couro', 'Vestido Floral', 'Tênis Esportivo', 'Moletom'
  ];

  final List<String> livros = const [
    'O Senhor dos Anéis', '1984', 'Dom Quixote', 'O Pequeno Príncipe', 'A Revolução dos Bichos', 'O Hobbit'
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Número de categorias (abas)
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Catálogo de Produtos'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.devices), text: 'Eletrônicos'),
              Tab(icon: Icon(Icons.checkroom), text: 'Roupas'),
              Tab(icon: Icon(Icons.menu_book), text: 'Livros'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Aba de Eletrônicos
            ListView.builder(
              itemCount: eletronicos.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: const Icon(Icons.laptop_mac),
                    title: Text(eletronicos[index]),
                    trailing: const Icon(Icons.shopping_cart_checkout),
                  ),
                );
              },
            ),
            // Aba de Roupas
            ListView.builder(
              itemCount: roupas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: const Icon(Icons.style),
                    title: Text(roupas[index]),
                    trailing: const Icon(Icons.shopping_cart_checkout),
                  ),
                );
              },
            ),
            // Aba de Livros
            ListView.builder(
              itemCount: livros.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: const Icon(Icons.import_contacts),
                    title: Text(livros[index]),
                    trailing: const Icon(Icons.shopping_cart_checkout),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
