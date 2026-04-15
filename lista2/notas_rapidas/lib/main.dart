import 'package:flutter/material.dart';

void main() {
  runApp(const NotasRapidasApp());
}

class Note {
  String title;
  String content;
  Note({required this.title, required this.content});
}

class NotasRapidasApp extends StatelessWidget {
  const NotasRapidasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notas Rápidas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const NotasScreen(),
    );
  }
}

class NotasScreen extends StatefulWidget {
  const NotasScreen({super.key});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  final List<Note> _notas = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  void _adicionarNota() {
    if (_titleController.text.trim().isNotEmpty && _contentController.text.trim().isNotEmpty) {
      setState(() {
        _notas.add(Note(
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
        ));
      });
      _titleController.clear();
      _contentController.clear();
      FocusScope.of(context).unfocus();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha o título e o conteúdo.')),
      );
    }
  }

  void _mostrarConteudo(BuildContext context, Note note) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(note.title),
          content: SingleChildScrollView(
            child: Text(note.content),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Rápidas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título da Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contentController,
              maxLines: 4, // Multilines
              keyboardType: TextInputType.multiline,
              decoration: const InputDecoration(
                labelText: 'Conteúdo da Nota',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _adicionarNota,
              child: const Text('Adicionar Nota'),
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Suas Notas:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _notas.isEmpty
                  ? const Center(child: Text('Nenhuma nota adicionada.'))
                  : ListView.builder(
                      itemCount: _notas.length,
                      itemBuilder: (context, index) {
                        final nota = _notas[index];
                        return Card(
                          child: ListTile(
                            title: Text(
                              nota.title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () => _mostrarConteudo(context, nota),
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
}
