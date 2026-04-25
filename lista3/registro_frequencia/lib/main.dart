import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'src/attendance_record.dart';
import 'src/attendance_repository.dart';
import 'src/attendance_repository_factory.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registro de Frequência',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const AttendancePage(),
    );
  }
}

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  late final AttendanceRepository _repository;
  final TextEditingController _nameController = TextEditingController();

  List<AttendanceRecord> _records = <AttendanceRecord>[];
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _repository = createAttendanceRepository();
    _loadRecords();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadRecords() async {
    final List<AttendanceRecord> records = await _repository.loadAll();
    if (!mounted) {
      return;
    }
    setState(() {
      _records = records;
      _isLoading = false;
    });
  }

  Future<void> _addName() async {
    final String name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um nome para registrar.')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final AttendanceRecord created = await _repository.insert(name);

    if (!mounted) {
      return;
    }

    setState(() {
      _records = <AttendanceRecord>[created, ..._records];
      _isSaving = false;
    });

    _nameController.clear();
  }

  Future<void> _deleteRecord(int id) async {
    await _repository.delete(id);
    if (!mounted) {
      return;
    }
    setState(() {
      _records.removeWhere((AttendanceRecord r) => r.id == id);
    });
  }


  @override
  Widget build(BuildContext context) {
    final Widget content = _isLoading
        ? const Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  key: const Key('nameField'),
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome',
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _addName(),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  key: const Key('addButton'),
                  onPressed: _isSaving ? null : _addName,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.person_add),
                  label: Text(_isSaving ? 'Salvando...' : 'Registrar Presença'),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Lista de Presença',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _records.isEmpty
                      ? const Center(child: Text('Nenhum nome registrado.'))
                      : ListView.builder(
                          itemCount: _records.length,
                          itemBuilder: (BuildContext context, int index) {
                            final AttendanceRecord item = _records[index];
                            return Card(
                              child: ListTile(
                                leading: CircleAvatar(
                                  child: Text('${item.id ?? '-'}'),
                                ),
                                title: Text(item.name),
                                subtitle: Text(
                                  item.createdAt.toLocal().toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                  onPressed: () => _deleteRecord(item.id!),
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
        title: const Text('Registro de Frequência'),
      ),
      body: content,
    );
  }
}
