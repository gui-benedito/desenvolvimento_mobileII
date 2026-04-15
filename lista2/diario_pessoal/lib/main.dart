import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

void main() {
  initializeDateFormatting('pt_BR', null).then((_) {
    runApp(const DiarioPessoalApp());
  });
}

class EntradaDiario {
  final String texto;

  EntradaDiario(this.texto);
}

class DiarioPessoalApp extends StatelessWidget {
  const DiarioPessoalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diário Pessoal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const DiarioScreen(),
    );
  }
}

class DiarioScreen extends StatefulWidget {
  const DiarioScreen({super.key});

  @override
  State<DiarioScreen> createState() => _DiarioScreenState();
}

class _DiarioScreenState extends State<DiarioScreen> {
  // Mapa que associa uma data (DateTime) a uma lista de entradas
  final Map<DateTime, List<EntradaDiario>> _entradas = {};

  DateTime _dataFocada = DateTime.now();
  DateTime? _dataSelecionada;
  final TextEditingController _entradaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _dataSelecionada = _dataFocada;
  }

  // Função para normalizar a data ignorando a hora (importante para o Map key)
  DateTime _normalizarData(DateTime data) {
    return DateTime.utc(data.year, data.month, data.day);
  }

  // Retorna os eventos de um dia específico (usado tanto para exibir quanto para o indicador)
  List<EntradaDiario> _getEventosDoDia(DateTime dia) {
    return _entradas[_normalizarData(dia)] ?? [];
  }

  void _salvarEntrada() {
    if (_entradaController.text.trim().isEmpty) return;

    final dataNormalizada = _normalizarData(_dataSelecionada!);
    final novaEntrada = EntradaDiario(_entradaController.text.trim());

    setState(() {
      if (_entradas[dataNormalizada] != null) {
        _entradas[dataNormalizada]!.add(novaEntrada);
      } else {
        _entradas[dataNormalizada] = [novaEntrada];
      }
    });

    _entradaController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _entradaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Pegando as entradas do dia atualmente selecionado para exibir na lista inferior
    final entradasSelecionadas = _dataSelecionada != null 
        ? _getEventosDoDia(_dataSelecionada!) 
        : [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diário Pessoal'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Calendário da biblioteca table_calendar
          TableCalendar<EntradaDiario>(
            locale: 'pt_BR',
            firstDay: DateTime.utc(2000, 1, 1),
            lastDay: DateTime.utc(2100, 12, 31),
            focusedDay: _dataFocada,
            selectedDayPredicate: (day) => isSameDay(_dataSelecionada, day),
            calendarFormat: CalendarFormat.month,
            startingDayOfWeek: StartingDayOfWeek.monday,
            eventLoader: _getEventosDoDia, // Informa ao calendário quais dias têm eventos (indicadores)
            onDaySelected: (selectedDay, focusedDay) {
              if (!isSameDay(_dataSelecionada, selectedDay)) {
                setState(() {
                  _dataSelecionada = selectedDay;
                  _dataFocada = focusedDay;
                });
              }
            },
            onPageChanged: (focusedDay) {
              _dataFocada = focusedDay;
            },
            calendarStyle: const CalendarStyle(
              markerDecoration: BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Divider(),
          // Formulário para Nova Entrada no dia selecionado
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Entrada para ${DateFormat('dd/MM/yyyy', 'pt_BR').format(_dataSelecionada!)}:',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _entradaController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'Escreva sobre o seu dia...',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.add_circle, size: 36, color: Colors.deepPurple),
                      onPressed: _salvarEntrada,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          // Lista de Entradas do Dia
          Expanded(
            child: entradasSelecionadas.isEmpty
                ? const Center(child: Text('Nenhuma entrada neste dia.'))
                : ListView.builder(
                    itemCount: entradasSelecionadas.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.book),
                        title: Text(entradasSelecionadas[index].texto),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
