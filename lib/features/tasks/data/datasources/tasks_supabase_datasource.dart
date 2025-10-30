import 'package:practica_10/main.dart';

class TasksSupabaseDatasource {
  static const String _table = 'tasks';

  Future<List<Map<String, dynamic>>> getAll() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];
    final data = await supabase
        .from(_table)
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return (data as List).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> create({
    required String title,
    required String description,
  }) async {
    final userId = supabase.auth.currentUser?.id;
    final inserted = await supabase
        .from(_table)
        .insert({
          'title': title,
          'description': description,
          'is_completed': false,
          'user_id': userId,
        })
        .select()
        .single();
    return inserted as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> update({
    required String id,
    String? title,
    String? description,
    bool? isCompleted,
  }) async {
    final updates = <String, dynamic>{};
    if (title != null) updates['title'] = title;
    if (description != null) updates['description'] = description;
    if (isCompleted != null) updates['is_completed'] = isCompleted;

    final updated = await supabase
        .from(_table)
        .update(updates)
        .eq('id', id)
        .select()
        .single();
    return updated as Map<String, dynamic>;
  }

  Future<void> delete(String id) async {
    await supabase.from(_table).delete().eq('id', id);
  }
}


