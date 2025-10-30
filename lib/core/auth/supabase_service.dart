import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String _url = 'https://qwvhwnsapbbnqwdrdzop.supabase.co';
  static const String _anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF3dmh3bnNhcGJibnF3ZHJkem9wIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE3MDI5MzIsImV4cCI6MjA3NzI3ODkzMn0.BGbq6BU45nOD_1I0HAnB_VilSs-cnZYvlBY0V2ZVGto';

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _url,
      anonKey: _anonKey,
    );
  }

  // Enviar magic link por email
  static Future<void> signInWithMagicLink(String email) async {
    await client.auth.signInWithOtp(
      email: email,
      emailRedirectTo: 'io.supabase.flutterquickstart://login-callback/',
    );
  }

  // Obtener sesión actual
  static Session? get currentSession => client.auth.currentSession;

  // Obtener usuario actual
  static User? get currentUser => client.auth.currentUser;

  // Escuchar cambios de autenticación
  static Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;

  // Cerrar sesión
  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  // Verificar si el usuario está autenticado
  static bool get isAuthenticated => currentSession != null;
}
