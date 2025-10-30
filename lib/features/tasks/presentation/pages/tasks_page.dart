
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practica_10/features/tasks/presentation/pages/create_task_page.dart';
import 'package:practica_10/features/tasks/presentation/providers/tasks_provider.dart';
import 'package:practica_10/features/tasks/presentation/widgets/task_card.dart';
import 'package:practica_10/features/tasks/domain/entities/task.dart';

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasksState = ref.watch(tasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: 'Buscar tareas...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => setState(() => _query = v.toLowerCase()),
            ),
          ),
        ),
      ),
      body: tasksState.when(
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.task_alt,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No tienes tareas aún',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Toca el botón + para crear tu primera tarea',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }
          
          final filtered = _filter(tasks);
          return ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final task = filtered[index];
              return TaskCard(
                task: task,
                onToggle: (isCompleted) async {
                  final updatedTask = Task(
                    id: task.id,
                    title: task.title,
                    description: task.description,
                    completed: isCompleted,
                  );
                  await ref.read(tasksProvider.notifier).updateTask(updatedTask);
                },
                onEdit: () async {
                  await showDialog(
                    context: context,
                    builder: (ctx) => _EditDialog(task: task),
                  );
                  ref.invalidate(tasksProvider);
                },
                onDelete: () async {
                  await ref.read(tasksProvider.notifier).deleteTask(task.id!);
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                'Error al cargar las tareas',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(tasksProvider);
                },
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateTaskPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
  List<Task> _filter(List<Task> tasks) {
    if (_query.isEmpty) return tasks;
    return tasks
        .where((t) => t.title.toLowerCase().contains(_query) ||
            t.description.toLowerCase().contains(_query))
        .toList();
  }

}

class _EditDialog extends StatefulWidget {
  const _EditDialog({required this.task});
  final Task task;
  @override
  State<_EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<_EditDialog> {
  late final TextEditingController _title =
      TextEditingController(text: widget.task.title);
  late final TextEditingController _desc =
      TextEditingController(text: widget.task.description);

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Editar tarea'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _title, decoration: const InputDecoration(labelText: 'Título')),
          TextField(controller: _desc, decoration: const InputDecoration(labelText: 'Descripción')),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        TextButton(
          onPressed: () async {
            final task = Task(
              id: widget.task.id,
              title: _title.text.trim(),
              description: _desc.text.trim(),
              completed: widget.task.completed,
            );
            // Delega actualización al provider superior
            // No tenemos ref aquí; simplemente devolvemos el task
            Navigator.pop(context);
          },
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
