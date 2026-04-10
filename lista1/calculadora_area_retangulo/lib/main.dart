import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraAreaRetanguloApp());
}

class CalculadoraAreaRetanguloApp extends StatelessWidget {
  const CalculadoraAreaRetanguloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Área',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const CalculadoraAreaHome(),
    );
  }
}

class CalculadoraAreaHome extends StatefulWidget {
  const CalculadoraAreaHome({super.key});

  @override
  State<CalculadoraAreaHome> createState() => _CalculadoraAreaHomeState();
}

class _CalculadoraAreaHomeState extends State<CalculadoraAreaHome> {
  final TextEditingController _larguraController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  String _resultado = '';

  void _calcularArea() {
    final String inputLargura = _larguraController.text.replaceAll(',', '.');
    final String inputAltura = _alturaController.text.replaceAll(',', '.');

    if (inputLargura.isEmpty || inputAltura.isEmpty) {
      setState(() {
        _resultado = 'Por favor, preencha largura e altura.';
      });
      return;
    }

    final double? largura = double.tryParse(inputLargura);
    final double? altura = double.tryParse(inputAltura);

    if (largura == null || largura <= 0 || altura == null || altura <= 0) {
      setState(() {
        _resultado = 'Valores inválidos. Insira números maiores que zero.';
      });
      return;
    }

    final double area = largura * altura;

    setState(() {
      _resultado = 'Área do Retângulo:\n${area.toStringAsFixed(2)} metros quadrados';
    });
    
    // Esconder teclado após clicar
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Área do Retângulo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.square_foot,
              size: 80,
              color: Colors.green,
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _larguraController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Largura',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.straighten),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _alturaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Altura',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.height),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _calcularArea,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular Área', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 48),
            Text(
              _resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _larguraController.dispose();
    _alturaController.dispose();
    super.dispose();
  }
}
