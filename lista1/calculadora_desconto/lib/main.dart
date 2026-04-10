import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraDescontoApp());
}

class CalculadoraDescontoApp extends StatelessWidget {
  const CalculadoraDescontoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Desconto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const CalculadoraDescontoHome(),
    );
  }
}

class ProdutoDiscount {
  final String id;
  final double precoOriginal;
  final double desconto;
  final double precoFinal;

  ProdutoDiscount({
    required this.id,
    required this.precoOriginal,
    required this.desconto,
    required this.precoFinal,
  });
}

class CalculadoraDescontoHome extends StatefulWidget {
  const CalculadoraDescontoHome({super.key});

  @override
  State<CalculadoraDescontoHome> createState() => _CalculadoraDescontoHomeState();
}

class _CalculadoraDescontoHomeState extends State<CalculadoraDescontoHome> {
  final TextEditingController _precoController = TextEditingController();
  final TextEditingController _descontoController = TextEditingController();
  final List<ProdutoDiscount> _historico = [];
  String _mensagemErro = '';

  void _calcularDesconto() {
    final String inputPreco = _precoController.text.replaceAll(',', '.');
    final String inputDesconto = _descontoController.text.replaceAll(',', '.');

    if (inputPreco.isEmpty || inputDesconto.isEmpty) {
      setState(() {
        _mensagemErro = 'Por favor, preencha ambos os campos.';
      });
      return;
    }

    final double? preco = double.tryParse(inputPreco);
    final double? desconto = double.tryParse(inputDesconto);

    if (preco == null || preco < 0 || desconto == null || desconto < 0 || desconto > 100) {
      setState(() {
        _mensagemErro = 'Valores inválidos. Verifique os dados.';
      });
      return;
    }

    final double precoFinal = preco - (preco * (desconto / 100));

    setState(() {
      _mensagemErro = '';
      _historico.insert(
        0,
        ProdutoDiscount(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          precoOriginal: preco,
          desconto: desconto,
          precoFinal: precoFinal,
        ),
      );
    });

    _precoController.clear();
    _descontoController.clear();
    
    // Esconder o teclado após calcular
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Desconto'),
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
                    controller: _precoController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Preço Original (R\$)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _descontoController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Desconto (%)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.percent),
                    ),
                  ),
                ),
              ],
            ),
            if (_mensagemErro.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                _mensagemErro,
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _calcularDesconto,
                icon: const Icon(Icons.calculate),
                label: const Text('Calcular e Adicionar', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Histórico de Produtos:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _historico.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhum produto calculado ainda.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _historico.length,
                      itemBuilder: (context, index) {
                        final item = _historico[index];
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.deepOrange.shade100,
                              child: const Icon(Icons.local_offer, color: Colors.deepOrange),
                            ),
                            title: Text(
                              'Preço Final: R\$ ${item.precoFinal.toStringAsFixed(2)}',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              'Original: R\$ ${item.precoOriginal.toStringAsFixed(2)} | Desconto: ${item.desconto.toStringAsFixed(1)}%',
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
    _precoController.dispose();
    _descontoController.dispose();
    super.dispose();
  }
}
