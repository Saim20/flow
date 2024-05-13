import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:upturn_linker/src/models/up_user.dart';
import 'package:upturn_linker/src/services/auth_service.dart';

class AuthController with ChangeNotifier {
  final AuthService _authService;

  AuthController(this._authService) {
  }

  UpUser? user;
  bool loggedIn = false;
  bool listenerRegistered = false;

  void registerAuthListener() {
    if (!listenerRegistered) {
      _authService.authListener((user) async {
        if (user != null) {
          loggedIn = true;
          notifyListeners();
          this.user = await _authService.getUser(user.email!);
          notifyListeners();
        } else {
          loggedIn = false;
          this.user = null;
          notifyListeners();
        }
      });
      listenerRegistered = true;
    }
  }

  Future<String> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    try {
      var currentUser =
          await _authService.signUp(email, password, fullName, phoneNumber);
      user = UpUser(
        id: currentUser!.id,
        email: email,
        fullname: fullName,
        phoneNumber: phoneNumber,
        profilePicture: const AssetImage('assets/images/default_user.png'),
      );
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
      final currentUser = await _authService.signIn(email, password);
      log(currentUser!.userMetadata.toString());
      user = UpUser(
        id: currentUser.id,
        email: currentUser.email!,
        fullname: currentUser.userMetadata?['full_name'],
        phoneNumber: currentUser.phone,
        profilePicture: const AssetImage('assets/images/default_user.png'),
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

  Future<String> signInWithGoogle() async {
    try {
      // * Sign in with Google
      final currentUser = await _authService.signInWithGoogle();
      log(currentUser.userMetadata.toString());

      log(currentUser.phone?? 'None');

      // * Set app user
      user = UpUser(
        id: currentUser.id,
        email: currentUser.email!,
        fullname: currentUser.userMetadata?['full_name'] ?? 'Google User',
        phoneNumber: currentUser.phone ?? '',
        profilePicture: currentUser.userMetadata?['picture'],
      );
      log('UpUser created');

      // * Upload user to database
      await _authService.createUser(
        email: currentUser.email!,
        fullName: currentUser.userMetadata?['full_name'] ?? 'Google User',
        phoneNumber: currentUser.phone,
        id: currentUser.id,
        profilePictureUrl: currentUser.userMetadata?['picture'],
      );
      log('User uploaded to database');

      notifyListeners();
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      return 'Error signing In';
    }
  }

  void signOut() {
    _authService.signOut();
    Future.delayed(const Duration(seconds: 1), () {
      user = null;
    });
    notifyListeners();
  }

  Future<String> sendPasswordResetEmail({required String email}) async {
    try {
      _authService.sendPasswordResetEmail(email);
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      return 'Error sending password reset email';
    }
  }
}
