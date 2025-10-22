import 'package:flutter/material.dart';
import 'package:flutter_application_1/program.dart';
import 'package:flutter_application_1/crud/create_program.dart';
import 'package:flutter_application_1/crud/read_program.dart';
import 'package:flutter_application_1/crud/update_program.dart';
import 'package:flutter_application_1/crud/delete_program.dart';

class ProgramListScreen extends StatefulWidget {
  const ProgramListScreen({super.key});

  @override
  State<ProgramListScreen> createState() => _ProgramListScreenState();
}

class _ProgramListScreenState extends State<ProgramListScreen> {
  final List<Program> _programs = [];

  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  void _addProgram() {
    final code = _codeController.text.trim();
    final description = _descriptionController.text.trim();

    if (code.isEmpty || description.isEmpty) return;

    final newProgram = CreateProgram.create(
      code: code,
      description: description,
    );

    setState(() {
      _programs.add(newProgram);
    });

    _codeController.clear();
    _descriptionController.clear();
  }

  void _updateProgram(int index) {
    final program = _programs[index];
    _codeController.text = program.code;
    _descriptionController.text = program.description;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Update Program'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _codeController,
                decoration: const InputDecoration(labelText: 'Code'),
              ),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                _codeController.clear();
                _descriptionController.clear();
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final updated = UpdateProgram.update(
                  program,
                  _codeController.text,
                  _descriptionController.text,
                );
                setState(() {
                  _programs[index] = updated;
                });
                _codeController.clear();
                _descriptionController.clear();
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _deleteProgram(int index) {
    setState(() {
      DeleteProgram.delete(_programs, index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final programs = ReadProgram.readAll(_programs);

    return Scaffold(
      appBar: AppBar(title: const Text('Program List')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(labelText: 'Code'),
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addProgram,
              child: const Text('Add Program'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: programs.isEmpty
                  ? const Center(child: Text('No programs yet.'))
                  : ListView.builder(
                      itemCount: programs.length,
                      itemBuilder: (context, index) {
                        final program = programs[index];
                        return ListTile(
                          title: Text('ID: ${program.id}'),
                          subtitle: Text(
                            'Code: ${program.code}\nDescription: ${program.description}',
                          ),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => _updateProgram(index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => _deleteProgram(index),
                              ),
                            ],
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
