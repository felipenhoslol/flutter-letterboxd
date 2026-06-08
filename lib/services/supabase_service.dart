import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/movie.dart';

class SupabaseService {
  static SupabaseClient get client => Supabase.instance.client;

  // ─── Auth ─────────────────────────────────────────────────────────────────

  static User? get currentUser => client.auth.currentUser;

  static Stream<AuthState> get authStateChanges =>
      client.auth.onAuthStateChange;

  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  static Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    return await client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'full_name': name.trim()},
    );
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  // ─── Movies ───────────────────────────────────────────────────────────────

  static Future<List<Movie>> getMovies() async {
    final data =
        await client.from('movies').select().order('title', ascending: true);
    return (data as List<dynamic>)
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // ─── Profile ──────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final data = await client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    return data;
  }
}
