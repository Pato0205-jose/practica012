import 'package:practica_10/features/tasks/domain/entities/task.dart';

abstract class TasksRepository {
  Future<List<Task>> getAllTasks();
  Future<Task> createTask(Task task);
  Future<Task> getTaskDetails(String taskId);
  Future<Task> updateTask(Task task);
  Future<void> deleteTask(String taskId);
}
