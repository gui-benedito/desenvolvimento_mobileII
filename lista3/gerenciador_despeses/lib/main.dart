import 'package:flutter/material.dart';

import 'src/expense.dart';
import 'src/expense_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Despesas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ExpensePage(),
    );
  }
}

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final ExpenseRepository _repository = ExpenseRepository();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _valueController = TextEditingController();

  List<Expense> _expenses = <Expense>[];
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadExpenses();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  Future<void> _loadExpenses() async {
    final List<Expense> items = await _repository.loadAll();
    if (!mounted) {
      return;
    }
    setState(() {
      _expenses = items;
      _isLoading = false;
    });
  }

  Future<void> _addExpense() async {
    final String description = _descriptionController.text.trim();
    final String rawValue = _valueController.text.trim().replaceAll(',', '.');
    final double? value = double.tryParse(rawValue);

    if (description.isEmpty || value == null || value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Informe descrição e um valor maior que zero.'),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final Expense newExpense = Expense(
      description: description,
      value: value,
      createdAt: DateTime.now(),
    );

    final List<Expense> updated = <Expense>[newExpense, ..._expenses];

    await _repository.saveAll(updated);

    if (!mounted) {
      return;
    }

    setState(() {
      _expenses = updated;
      _isSaving = false;
    });

    _descriptionController.clear();
    _valueController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Despesa adicionada com sucesso.')),
    );
  }

  String _currency(double value) {
    return 'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  Widget build(BuildContext context) {
    final Widget body = _isLoading
        ? const Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  key: const Key('descriptionField'),
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  key: const Key('valueField'),
                  controller: _valueController,
                  decoration: const InputDecoration(
                    labelText: 'Valor',
                    border: OutlineInputBorder(),
                    prefixText: 'R\$ ',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  key: const Key('addExpenseButton'),
                  onPressed: _isSaving ? null : _addExpense,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add),
                  label: Text(_isSaving ? 'Salvando...' : 'Adicionar Gasto'),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Histórico de Gastos',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _expenses.isEmpty
                      ? const Center(
                          child: Text('Nenhum gasto salvo ainda.'),
                        )
                      : ListView.builder(
                          itemCount: _expenses.length,
                          itemBuilder: (BuildContext context, int index) {
                            final Expense item = _expenses[index];
                            return Card(
                              child: ListTile(
                                title: Text(item.description),
                                subtitle: Text(
                                  item.createdAt.toLocal().toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: Text(
                                  _currency(item.value),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Gerenciador de Despesas'),
      ),
      body: body,
    );
  }
}
