class TaskModel {
  const TaskModel({
    this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });

  final int? id;
  final String title;
  final String description;
  final bool completed;

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int?,
      title: json['title'] as String,
      description: json['body'] as String, // JSONPlaceholder uses 'body' instead of 'description'
      completed: json['completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': description, // JSONPlaceholder uses 'body' instead of 'description'
      'completed': completed,
    };
  }

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    bool? completed,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
    );
  }
}