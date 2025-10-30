import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

// Flujo de cambios de autenticación -> User? directo
final authStateProvider = StreamProvider<User?>((ref) {
  return SupabaseService.authStateChanges.map((data) => data.session?.user);
});

// Usuario actual
final currentUserProvider = Provider<User?>((ref) {
  // Cuando cambie el stream anterior, este provider se invalidará al usarse en widgets
  ref.watch(authStateProvider);
  return SupabaseService.currentUser;
});

// Sesión autenticada o no
final isAuthenticatedProvider = Provider<bool>((ref) {
  ref.watch(authStateProvider);
  return SupabaseService.currentSession != null;
});
