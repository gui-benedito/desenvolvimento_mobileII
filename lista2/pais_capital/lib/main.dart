import 'package:flutter/material.dart';

void main() {
  runApp(const PaisCapitalApp());
}

class Pais {
  final String pais;
  final String capital;

  const Pais(this.pais, this.capital);

  @override
  String toString() {
    return '$pais - $capital';
  }
}

class PaisCapitalApp extends StatelessWidget {
  const PaisCapitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seleção de Países e Capitais',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const SelecaoPaisScreen(),
    );
  }
}

class SelecaoPaisScreen extends StatefulWidget {
  const SelecaoPaisScreen({super.key});

  @override
  State<SelecaoPaisScreen> createState() => _SelecaoPaisScreenState();
}

class _SelecaoPaisScreenState extends State<SelecaoPaisScreen> {
  // Lista de objetos
  static const List<Pais> _paises = [
    Pais('Alemanha', 'Berlim'),
    Pais('Argentina', 'Buenos Aires'),
    Pais('Austrália', 'Camberra'),
    Pais('Brasil', 'Brasília'),
    Pais('Canadá', 'Ottawa'),
    Pais('Chile', 'Santiago'),
    Pais('China', 'Pequim'),
    Pais('Colômbia', 'Bogotá'),
    Pais('Coreia do Sul', 'Seul'),
    Pais('Egito', 'Cairo'),
    Pais('Espanha', 'Madri'),
    Pais('Estados Unidos', 'Washington, D.C.'),
    Pais('França', 'Paris'),
    Pais('Grécia', 'Atenas'),
    Pais('Índia', 'Nova Délhi'),
    Pais('Itália', 'Roma'),
    Pais('Japão', 'Tóquio'),
    Pais('México', 'Cidade do México'),
    Pais('Peru', 'Lima'),
    Pais('Portugal', 'Lisboa'),
    Pais('Reino Unido', 'Londres'),
    Pais('Rússia', 'Moscou'),
    Pais('África do Sul', 'Pretória / Cidade do Cabo / Bloemfontein'),
  ];

  String _capitalSelecionada = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Países e Capitais'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escolha um país:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Autocomplete<Pais>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Pais>.empty();
                }
                return _paises.where((Pais option) {
                  return option.pais
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase());
                });
              },
              displayStringForOption: (Pais option) => option.pais,
              onSelected: (Pais selection) {
                setState(() {
                  _capitalSelecionada = selection.capital;
                });
              },
              fieldViewBuilder: (BuildContext context,
                  TextEditingController fieldTextEditingController,
                  FocusNode fieldFocusNode,
                  VoidCallback onFieldSubmitted) {
                return TextField(
                  controller: fieldTextEditingController,
                  focusNode: fieldFocusNode,
                  decoration: const InputDecoration(
                    labelText: 'Digite o nome do país',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.public),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'Capital:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Exibindo a capital em um TextField (somente leitura)
            TextField(
              readOnly: true,
              controller: TextEditingController(text: _capitalSelecionada),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.black12,
                hintText: 'A capital aparecerá aqui...',
              ),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
