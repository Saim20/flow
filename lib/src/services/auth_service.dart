import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabaseClient;
  late final GoTrueClient auth;

  AuthService(this._supabaseClient) {
    auth = _supabaseClient.auth;
  }

  Future<User?> signUp(String email, String password) async {
    try {
      final response =
          await auth.signUp(password: password, email: email);
      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final response = await auth
          .signInWithPassword(password: password, email: email);
      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  User? getCurrentUser() {
    final response = auth.currentUser;
    if (response == null) {
      // Handle error
      log('Not logged in');
      return null;
    } else {
      // Return current user
      return response;
    }
  }
}
