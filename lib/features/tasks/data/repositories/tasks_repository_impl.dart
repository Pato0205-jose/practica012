import 'package:practica_10/features/tasks/data/datasources/tasks_supabase_datasource.dart';
import 'package:practica_10/features/tasks/domain/entities/task.dart';
import 'package:practica_10/features/tasks/domain/repositories/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksSupabaseDatasource _ds;
  
  TasksRepositoryImpl(this._ds);
  
  @override
  Future<List<Task>> getAllTasks() async {
    final rows = await _ds.getAll();
    return rows
        .map((json) => Task(
              id: json['id'] as String,
              title: json['title'] as String,
              description: (json['description'] ?? '') as String,
              completed: (json['is_completed'] as bool?) ?? false,
            ))
        .toList();
  }

  @override
  Future<Task> createTask(Task task) async {
    final json = await _ds.create(title: task.title, description: task.description);
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: (json['description'] ?? '') as String,
      completed: (json['is_completed'] as bool?) ?? false,
    );
  }
  
  @override
  Future<Task> getTaskDetails(String taskId) async {
    throw UnimplementedError();
  }

  @override
  Future<Task> updateTask(Task task) async {
    final json = await _ds.update(
      id: task.id!,
      title: task.title,
      description: task.description,
      isCompleted: task.completed,
    );
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: (json['description'] ?? '') as String,
      completed: (json['is_completed'] as bool?) ?? false,
    );
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _ds.delete(taskId);
  }
}