import 'package:flutter/material.dart';

void main() {
  runApp(const TarefasDiariasApp());
}

class TarefasDiariasApp extends StatelessWidget {
  const TarefasDiariasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarefas Diárias',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const TarefasDiariasHome(),
    );
  }
}

enum Prioridade { baixa, media, alta }

class Tarefa {
  String nome;
  String descricao;
  bool concluida;
  Prioridade prioridade;

  Tarefa({
    required this.nome,
    required this.descricao,
    this.concluida = false,
    required this.prioridade,
  });
}

class TarefasDiariasHome extends StatefulWidget {
  const TarefasDiariasHome({super.key});

  @override
  State<TarefasDiariasHome> createState() => _TarefasDiariasHomeState();
}

class _TarefasDiariasHomeState extends State<TarefasDiariasHome> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  Prioridade _prioridadeSelecionada = Prioridade.baixa;
  final List<Tarefa> _tarefas = [];

  void _adicionarTarefa() {
    final String nome = _nomeController.text.trim();
    final String descricao = _descricaoController.text.trim();

    if (nome.isNotEmpty) {
      setState(() {
        _tarefas.insert(
          0,
          Tarefa(
            nome: nome,
            descricao: descricao,
            prioridade: _prioridadeSelecionada,
          ),
        );
      });
      _nomeController.clear();
      _descricaoController.clear();
      setState(() {
        _prioridadeSelecionada = Prioridade.baixa;
      });
      FocusScope.of(context).unfocus();
    }
  }

  void _alternarConclusao(int index, bool? valor) {
    if (valor != null) {
      setState(() {
        _tarefas[index].concluida = valor;
      });
    }
  }

  void _removerTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });
  }

  Color _corPrioridade(Prioridade p) {
    switch (p) {
      case Prioridade.alta:
        return Colors.red;
      case Prioridade.media:
        return Colors.orange;
      case Prioridade.baixa:
        return Colors.green;
    }
  }

  String _textoPrioridade(Prioridade p) {
    switch (p) {
      case Prioridade.alta:
        return 'Alta';
      case Prioridade.media:
        return 'Média';
      case Prioridade.baixa:
        return 'Baixa';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarefas Diárias'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome da tarefa',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.assignment),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição (opcional)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Prioridade:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Radio<Prioridade>(
                        value: Prioridade.baixa,
                        groupValue: _prioridadeSelecionada,
                        onChanged: (Prioridade? valor) {
                          setState(() {
                            _prioridadeSelecionada = valor!;
                          });
                        },
                      ),
                      const Text('Baixa'),
                      Radio<Prioridade>(
                        value: Prioridade.media,
                        groupValue: _prioridadeSelecionada,
                        onChanged: (Prioridade? valor) {
                          setState(() {
                            _prioridadeSelecionada = valor!;
                          });
                        },
                      ),
                      const Text('Média'),
                      Radio<Prioridade>(
                        value: Prioridade.alta,
                        groupValue: _prioridadeSelecionada,
                        onChanged: (Prioridade? valor) {
                          setState(() {
                            _prioridadeSelecionada = valor!;
                          });
                        },
                      ),
                      const Text('Alta'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _adicionarTarefa,
                icon: const Icon(Icons.add_task),
                label: const Text('Adicionar Tarefa', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const Divider(height: 32, thickness: 2),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Suas Tarefas:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _tarefas.isEmpty
                  ? const Center(
                      child: Text(
                        'Você não tem tarefas diárias adicionadas.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _tarefas.length,
                      itemBuilder: (context, index) {
                        final tarefa = _tarefas[index];
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: Checkbox(
                              value: tarefa.concluida,
                              onChanged: (bool? valor) => _alternarConclusao(index, valor),
                            ),
                            title: Text(
                              tarefa.nome,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                decoration: tarefa.concluida ? TextDecoration.lineThrough : null,
                                color: tarefa.concluida ? Colors.grey : Colors.black87,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (tarefa.descricao.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    tarefa.descricao,
                                    style: TextStyle(
                                      decoration: tarefa.concluida ? TextDecoration.lineThrough : null,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.flag,
                                      size: 16,
                                      color: _corPrioridade(tarefa.prioridade),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Prioridade ${_textoPrioridade(tarefa.prioridade)}',
                                      style: TextStyle(
                                        color: _corPrioridade(tarefa.prioridade),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () => _removerTarefa(index),
                            ),
                            isThreeLine: tarefa.descricao.isNotEmpty,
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
    _nomeController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }
}
