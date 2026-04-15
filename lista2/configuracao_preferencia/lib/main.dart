import 'package:flutter/material.dart';

void main() {
  runApp(const PreferenciasApp());
}

class PreferenciasApp extends StatefulWidget {
  const PreferenciasApp({super.key});

  @override
  State<PreferenciasApp> createState() => _PreferenciasAppState();
}

class _PreferenciasAppState extends State<PreferenciasApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme(String theme) {
    setState(() {
      if (theme == 'Claro') {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.dark;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Configurações de Preferência',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.light),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      home: ConfigScreen(onThemeChanged: toggleTheme),
    );
  }
}

class ConfigScreen extends StatefulWidget {
  final Function(String) onThemeChanged;

  const ConfigScreen({super.key, required this.onThemeChanged});

  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen> {
  String _temaSelecionado = 'Claro';
  String _idiomaSelecionado = 'Português';
  final TextEditingController _nomeController = TextEditingController();
  
  String _nomeSalvo = '';

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  void _atualizarNome(String value) {
    setState(() {
      _nomeSalvo = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tema:', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Claro'),
                    value: 'Claro',
                    groupValue: _temaSelecionado,
                    onChanged: (String? value) {
                      setState(() {
                        _temaSelecionado = value!;
                      });
                      widget.onThemeChanged(value!);
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Escuro'),
                    value: 'Escuro',
                    groupValue: _temaSelecionado,
                    onChanged: (String? value) {
                      setState(() {
                        _temaSelecionado = value!;
                      });
                      widget.onThemeChanged(value!);
                    },
                  ),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Idioma:', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            RadioListTile<String>(
              title: const Text('Português'),
              value: 'Português',
              groupValue: _idiomaSelecionado,
              onChanged: (String? value) {
                setState(() {
                  _idiomaSelecionado = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Inglês'),
              value: 'Inglês',
              groupValue: _idiomaSelecionado,
              onChanged: (String? value) {
                setState(() {
                  _idiomaSelecionado = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Espanhol'),
              value: 'Espanhol',
              groupValue: _idiomaSelecionado,
              onChanged: (String? value) {
                setState(() {
                  _idiomaSelecionado = value!;
                });
              },
            ),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Nome de Usuário:', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nomeController,
              onChanged: _atualizarNome,
              decoration: const InputDecoration(
                labelText: 'Digite seu nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Suas Seleções Atuais:', 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Nome: ${_nomeSalvo.isEmpty ? "Não definido" : _nomeSalvo}', 
                    style: const TextStyle(fontSize: 16)
                  ),
                  Text(
                    'Tema: $_temaSelecionado', 
                    style: const TextStyle(fontSize: 16)
                  ),
                  Text(
                    'Idioma: $_idiomaSelecionado', 
                    style: const TextStyle(fontSize: 16)
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
