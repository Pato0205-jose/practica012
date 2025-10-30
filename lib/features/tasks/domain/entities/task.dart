class Task {
  const Task({
    this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });

  final String? id; // uuid en Supabase
  final String title;
  final String description;
  final bool completed;
}
