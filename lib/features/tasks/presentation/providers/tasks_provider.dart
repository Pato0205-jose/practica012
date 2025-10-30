import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practica_10/features/tasks/data/datasources/tasks_supabase_datasource.dart';
import 'package:practica_10/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:practica_10/features/tasks/domain/entities/task.dart';
import 'package:practica_10/features/tasks/domain/repositories/tasks_repository.dart';

// Supabase datasource
final tasksSupabaseDatasourceProvider = Provider<TasksSupabaseDatasource>((ref) {
  return TasksSupabaseDatasource();
});

// Provider for TasksRepository
final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepositoryImpl(ref.watch(tasksSupabaseDatasourceProvider));
});

class TasksNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    return ref.read(tasksRepositoryProvider).getAllTasks();
  }

  Future<void> createTask(String title, String description) async {
    state = const AsyncValue.loading();
    
    try {
      final newTask = Task(title: title, description: description);
      final createdTask = await ref.read(tasksRepositoryProvider).createTask(newTask);
      state.whenData((tasks) {
        state = AsyncValue.data([...tasks, createdTask]);
      });
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> updateTask(Task task) async {
    state = const AsyncValue.loading();
    
    try {
      final updatedTask = await ref.read(tasksRepositoryProvider).updateTask(task);
      state.whenData((tasks) {
        final updatedTasks = tasks.map((t) => t.id == task.id ? updatedTask : t).toList();
        state = AsyncValue.data(updatedTasks);
      });
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> deleteTask(String taskId) async {
    state = const AsyncValue.loading();
    
    try {
      await ref.read(tasksRepositoryProvider).deleteTask(taskId);
      state.whenData((tasks) {
        final filteredTasks = tasks.where((t) => t.id != taskId).toList();
        state = AsyncValue.data(filteredTasks);
      });
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<Task>>(() {
  return TasksNotifier();
});
