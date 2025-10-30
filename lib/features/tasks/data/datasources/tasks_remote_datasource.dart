import 'package:practica_10/core/local/local_storage_service.dart';
import 'package:practica_10/features/tasks/data/models/task_model.dart';

class TasksLocalDataSource {
  TasksLocalDataSource();
  
  // Create a new task
  Future<TaskModel> createTask(TaskModel task) async {
    final tasks = await LocalStorageService.getTasks();
    final newId = tasks.isEmpty ? 1 : (tasks.map((t) => t['id'] as int).reduce((a, b) => a > b ? a : b) + 1);
    
    final taskData = task.copyWith(id: newId).toJson();
    await LocalStorageService.addTask(taskData);
    
    return TaskModel.fromJson(taskData);
  }
  
  // Get task details
  Future<TaskModel> getTaskDetails(int taskId) async {
    final tasks = await LocalStorageService.getTasks();
    final taskData = tasks.firstWhere((task) => task['id'] == taskId);
    return TaskModel.fromJson(taskData);
  }
  
  // Get all tasks
  Future<List<TaskModel>> getAllTasks() async {
    final tasks = await LocalStorageService.getTasks();
    return tasks
        .map((json) => TaskModel.fromJson(json))
        .toList();
  }
  
  // Update task
  Future<TaskModel> updateTask(TaskModel task) async {
    final taskData = task.toJson();
    await LocalStorageService.updateTask(task.id!, taskData);
    return TaskModel.fromJson(taskData);
  }
  
  // Delete task
  Future<void> deleteTask(int taskId) async {
    await LocalStorageService.deleteTask(taskId);
  }
}