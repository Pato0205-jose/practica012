import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _tasksKey = 'tasks';
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<List<Map<String, dynamic>>> getTasks() async {
    if (_prefs == null) await init();
    final tasksJson = _prefs!.getString(_tasksKey);
    if (tasksJson == null) return [];
    
    final List<dynamic> tasksList = json.decode(tasksJson);
    return tasksList.cast<Map<String, dynamic>>();
  }

  static Future<void> saveTasks(List<Map<String, dynamic>> tasks) async {
    if (_prefs == null) await init();
    final tasksJson = json.encode(tasks);
    await _prefs!.setString(_tasksKey, tasksJson);
  }

  static Future<void> addTask(Map<String, dynamic> task) async {
    final tasks = await getTasks();
    tasks.add(task);
    await saveTasks(tasks);
  }

  static Future<void> updateTask(int id, Map<String, dynamic> updatedTask) async {
    final tasks = await getTasks();
    final index = tasks.indexWhere((task) => task['id'] == id);
    if (index != -1) {
      tasks[index] = updatedTask;
      await saveTasks(tasks);
    }
  }

  static Future<void> deleteTask(int id) async {
    final tasks = await getTasks();
    tasks.removeWhere((task) => task['id'] == id);
    await saveTasks(tasks);
  }
}

