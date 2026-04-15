import 'package:flutter/material.dart';

void main() {
  runApp(const AgendamentoEventosApp());
}

class Evento {
  final String nome;
  final DateTime data;
  final String hora;

  Evento({required this.nome, required this.data, required this.hora});
}

class AgendamentoEventosApp extends StatelessWidget {
  const AgendamentoEventosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agendamento de Eventos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const AgendamentoScreen(),
    );
  }
}

class AgendamentoScreen extends StatefulWidget {
  const AgendamentoScreen({super.key});

  @override
  State<AgendamentoScreen> createState() => _AgendamentoScreenState();
}

class _AgendamentoScreenState extends State<AgendamentoScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _horaController = TextEditingController();
  
  DateTime _dataSelecionada = DateTime.now();
  final List<Evento> _eventos = [];

  void _adicionarEvento() {
    final nome = _nomeController.text.trim();
    final hora = _horaController.text.trim();

    if (nome.isNotEmpty && hora.isNotEmpty) {
      setState(() {
        _eventos.add(Evento(
          nome: nome,
          data: _dataSelecionada,
          hora: hora,
        ));
      });
      _nomeController.clear();
      _horaController.clear();
      FocusScope.of(context).unfocus();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha o nome e a hora do evento.')),
      );
    }
  }

  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}';
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _horaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendamento de Eventos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Selecione uma Data:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: CalendarDatePicker(
                  initialDate: _dataSelecionada,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  onDateChanged: (DateTime date) {
                    setState(() {
                      _dataSelecionada = date;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Evento',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.event),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _horaController,
                decoration: const InputDecoration(
                  labelText: 'Hora do Evento (ex: 14:30)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.access_time),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _adicionarEvento,
                icon: const Icon(Icons.add),
                label: const Text('Agendar Evento'),
              ),
              const SizedBox(height: 32),
              const Text(
                'Eventos Agendados:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _eventos.isEmpty
                  ? const Text('Nenhum evento agendado ainda.')
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _eventos.length,
                      itemBuilder: (context, index) {
                        final evento = _eventos[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.event_available, color: Colors.green),
                            title: Text(evento.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('Data: ${_formatarData(evento.data)} às ${evento.hora}'),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
