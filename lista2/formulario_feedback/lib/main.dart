import 'package:flutter/material.dart';

void main() {
  runApp(const FormularioFeedbackApp());
}

class FormularioFeedbackApp extends StatelessWidget {
  const FormularioFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulário de Feedback',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const FeedbackScreen(),
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _comentariosController = TextEditingController();

  String _avaliacao = 'Excelente';

  void _enviarFeedback() {
    if (_nomeController.text.trim().isEmpty || _emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha nome e email.')),
      );
      return;
    }

    // Simula o envio
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Feedback Enviado!'),
          content: Text('Obrigado pelo seu feedback, ${_nomeController.text}.\nSua avaliação: $_avaliacao foi registrada com sucesso!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Limpar o formulário após enviar
                setState(() {
                  _nomeController.clear();
                  _emailController.clear();
                  _comentariosController.clear();
                  _avaliacao = 'Excelente';
                });
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _comentariosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulário de Feedback'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Avalie nosso serviço:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            RadioListTile<String>(
              title: const Text('Excelente'),
              value: 'Excelente',
              groupValue: _avaliacao,
              onChanged: (String? value) {
                setState(() {
                  _avaliacao = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Bom'),
              value: 'Bom',
              groupValue: _avaliacao,
              onChanged: (String? value) {
                setState(() {
                  _avaliacao = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Regular'),
              value: 'Regular',
              groupValue: _avaliacao,
              onChanged: (String? value) {
                setState(() {
                  _avaliacao = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Ruim'),
              value: 'Ruim',
              groupValue: _avaliacao,
              onChanged: (String? value) {
                setState(() {
                  _avaliacao = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _comentariosController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Comentários (Opcional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _enviarFeedback,
                child: const Text('Enviar Feedback'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
