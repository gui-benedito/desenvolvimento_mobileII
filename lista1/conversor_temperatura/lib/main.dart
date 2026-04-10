import 'package:flutter/material.dart';

void main() {
  runApp(const TempConverterApp());
}

class TempConverterApp extends StatelessWidget {
  const TempConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversor de Temperatura',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TempConverterHome(),
    );
  }
}

class TempConverterHome extends StatefulWidget {
  const TempConverterHome({super.key});

  @override
  State<TempConverterHome> createState() => _TempConverterHomeState();
}

class _TempConverterHomeState extends State<TempConverterHome> {
  final TextEditingController _celsiusController = TextEditingController();
  String _result = '';

  void _convertTemperature() {
    final String input = _celsiusController.text;
    if (input.isEmpty) {
      setState(() {
        _result = 'Por favor, insira um valor.';
      });
      return;
    }

    final double? celsius = double.tryParse(input.replaceAll(',', '.'));
    if (celsius == null) {
      setState(() {
        _result = 'Valor inválido. Insira um número.';
      });
      return;
    }

    final double fahrenheit = (celsius * 9 / 5) + 32;
    setState(() {
      _result = '${celsius.toStringAsFixed(1)} °C = ${fahrenheit.toStringAsFixed(1)} °F';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de Temperatura'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.thermostat_outlined,
              size: 100,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 48),
            TextField(
              controller: _celsiusController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Temperatura em Celsius (°C)',
                border: OutlineInputBorder(),
                filled: true,
                prefixIcon: Icon(Icons.device_thermostat),
              ),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _convertTemperature,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Converter para Fahrenheit',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 48),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _celsiusController.dispose();
    super.dispose();
  }
}
