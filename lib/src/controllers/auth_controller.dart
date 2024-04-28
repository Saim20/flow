import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:upturn_linker/src/models/up_user.dart';
import 'package:upturn_linker/src/services/auth_service.dart';

class AuthController with ChangeNotifier {
  final AuthService _authService;

  AuthController(this._authService);

  UpUser? user;

  Future<String> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    try {
      await _authService.signUp(email, password);
      user = UpUser(
        email: email,
        fullname: fullName,
        phoneNumber: phoneNumber,
      );
      // TODO: Save user to database
      notifyListeners();
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      if (e is AuthException && e.statusCode == '23505') {
        return 'Email already in use';
      }
      return 'Error signing Up';
    }
  }

  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _authService.signIn(email, password);
      final currentUser = await _authService.getCurrentUser();
      user = UpUser(
        email: currentUser!.email!,
        fullname: currentUser.userMetadata?['name'] ?? 'Saim Ul Islam',
        phoneNumber: currentUser.phone ?? '01798355165',
      );
      notifyListeners();
      return 'success';
    } on AuthException catch (e) {
      log(e.toString());
      if (e.statusCode == '400') {
        return 'Invalid email or password';
      }
      return 'Error signing In';
    }
  }

  checkLogin() async {
    final currentUser = await _authService.getCurrentUser();
    if (currentUser != null) {
      user = UpUser(
        email: currentUser.email!,
        fullname:  'Saim Ul Islam',
        phoneNumber: currentUser.phone ?? '01798355165',
      );
    }
    notifyListeners();
  }
}
