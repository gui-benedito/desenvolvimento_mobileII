import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraMediaApp());
}

class CalculadoraMediaApp extends StatelessWidget {
  const CalculadoraMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Média',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const CalculadoraMediaHome(),
    );
  }
}

class CalculadoraMediaHome extends StatefulWidget {
  const CalculadoraMediaHome({super.key});

  @override
  State<CalculadoraMediaHome> createState() => _CalculadoraMediaHomeState();
}

class _CalculadoraMediaHomeState extends State<CalculadoraMediaHome> {
  final TextEditingController _nota1Controller = TextEditingController();
  final TextEditingController _nota2Controller = TextEditingController();
  final TextEditingController _nota3Controller = TextEditingController();
  String _result = '';

  void _calcularMedia() {
    final String input1 = _nota1Controller.text.replaceAll(',', '.');
    final String input2 = _nota2Controller.text.replaceAll(',', '.');
    final String input3 = _nota3Controller.text.replaceAll(',', '.');

    if (input1.isEmpty || input2.isEmpty || input3.isEmpty) {
      setState(() {
        _result = 'Por favor, preencha todas as notas.';
      });
      return;
    }

    final double? nota1 = double.tryParse(input1);
    final double? nota2 = double.tryParse(input2);
    final double? nota3 = double.tryParse(input3);

    if (nota1 == null || nota2 == null || nota3 == null) {
      setState(() {
        _result = 'Valores inválidos. Insira números.';
      });
      return;
    }

    final double media = (nota1 + nota2 + nota3) / 3;
    setState(() {
      _result = 'Média Aritmética: ${media.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Média'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.calculate_outlined,
              size: 80,
              color: Colors.teal,
            ),
            const SizedBox(height: 32),
            _buildTextField(
              controller: _nota1Controller,
              label: 'Nota 1',
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _nota2Controller,
              label: 'Nota 2',
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _nota3Controller,
              label: 'Nota 3',
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _calcularMedia,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Calcular Média',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 48),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        prefixIcon: const Icon(Icons.grade),
      ),
      style: const TextStyle(fontSize: 18),
    );
  }

  @override
  void dispose() {
    _nota1Controller.dispose();
    _nota2Controller.dispose();
    _nota3Controller.dispose();
    super.dispose();
  }
}
