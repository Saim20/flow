import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/models/up_user.dart';
import 'package:third_eye/controllers/auth_service.dart';


final authController = AuthController(AuthService(
  dataController,
));

class AuthController with ChangeNotifier {
  final AuthService _authService;

  AuthController(this._authService);

  UpUser? user;
  bool loggedIn = false;
  bool listenerRegistered = false;

  void registerAuthListener() {
    if (!listenerRegistered) {
      _authService.authListener((user) async {
        if (user != null) {
          loggedIn = true;
          notifyListeners();
          await _authService.listenToUser(
            id: user.uid,
            listener: (user) {
              this.user = user;
              postLoginRoutine();
              notifyListeners();
            },
          );
        } else {
          loggedIn = false;
          this.user = null;
          notifyListeners();
        }
      });
      listenerRegistered = true;
    }
  }

  void postLoginRoutine() {
    if (user!.company != null) {
      _authService.companyPostLogin();
    } else {
      _authService.userPostLogin();
    }
    notifyListeners();
  }

  Future<String> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    try {
      final currentUser =
          await _authService.signUp(email, password, fullName, phoneNumber);
      user = UpUser(
        email: email,
        fullname: fullName,
        phoneNumber: phoneNumber,
        profilePicture: const AssetImage('assets/images/default_user.png'),
        role: 'user',
        uid: currentUser!.uid,
      );
      // * Upload user to database
      await _authService.createUser(
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        id: currentUser!.uid,
        profilePictureUrl: currentUser.photoURL,
      );
      notifyListeners();
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      return 'Error signing Up';
    }
  }

  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final currentUser = await _authService.signIn(email, password);
      user = UpUser(
        email: currentUser!.email!,
        fullname: currentUser.displayName ?? 'User',
        phoneNumber: currentUser.phoneNumber,
        profilePicture: const AssetImage('assets/images/default_user.png'),
        role: 'user',
        uid: currentUser.uid,
      );
      if (user!.company == null) {
        _authService.userPostLogin();
      } else {
        _authService.companyPostLogin();
      }
      notifyListeners();
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      if (e.toString().contains('invalid-credential')) {
        return 'Invalid login credentials';
      }
      return 'Error signing In';
    }
  }

  Future<String> signInWithGoogle() async {
    try {
      // * Sign in with Google
      final currentUser = await _authService.signInWithGoogle();

      // * Set app user
      user = UpUser(
        email: currentUser!.email!,
        fullname: currentUser.displayName ?? 'Google User',
        phoneNumber: currentUser.phoneNumber ?? '',
        profilePicture: CachedNetworkImageProvider(currentUser.photoURL ?? ''),
        role: 'user',
        uid: currentUser.uid,
      );
      log('UpUser created');

      // * Upload user to database
      await _authService.createUser(
        email: currentUser.email!,
        fullName: currentUser.displayName ?? 'Google User',
        phoneNumber: currentUser.phoneNumber,
        id: currentUser.uid,
        profilePictureUrl: currentUser.photoURL,
      );
      log('User uploaded to database');

      notifyListeners();
      return 'success';
    } on Exception catch (e) {
      log(e.toString());
      return 'Error signing In';
    }
  }

  void signOut() async {
    _authService.signOut();
    notifyListeners();
    Future.delayed(const Duration(seconds: 1), () {
      user = null;
      notifyListeners();
    });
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
