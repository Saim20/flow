import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/up_user.dart';

class AuthService {
  final DataController _dataController;
  final _auth = FirebaseAuth.instance;

  AuthService(this._dataController);

  void authListener(Function(User?) listener) {
    _auth.authStateChanges().listen(
      (user) {
        if (user != null) {
          listener(user);
        } else {
          listener(null);
        }
      },
    );
  }

  companyPostLogin() {
    _dataController.companyPostLogin();
  }

  userPostLogin() {
    // * Use if required
    _dataController.userPostLogin();
  }

  Future<User?> signUp(String email, String password, String fullName,
      String phoneNumber) async {
    try {
      // * Sign up
      final response = await _auth.createUserWithEmailAndPassword(
          password: password, email: email);

      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final response = await _auth.signInWithEmailAndPassword(
          password: password, email: email);
      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<User?> signInWithGoogle() async {
    try {
      /// Web Client ID that you registered with Google Cloud.
      const webClientId =
          '631680094555-2psqisimlsqt3qeni8qli0vt4fuech4a.apps.googleusercontent.com';

      /// iOS Client ID that you registered with Google Cloud.
      const iosClientId =
          '631680094555-2psqisimlsqt3qeni8qli0vt4fuech4a.apps.googleusercontent.com';

      // Google sign in on Android will work without providing the Android
      // Client ID registered on Google Cloud.

      if (kIsWeb) {
        // The `GoogleAuthProvider` can only be used while running on the web
        GoogleAuthProvider authProvider = GoogleAuthProvider();

        try {
          await _auth.signInWithPopup(authProvider);
        } catch (e) {
          log(e.toString());
        }
      } else {
        final GoogleSignIn googleSignIn = GoogleSignIn(
          clientId: iosClientId,
          serverClientId: kIsWeb ? null : webClientId,
          scopes: [
            'email',
            'https://www.googleapis.com/auth/user.phonenumbers.read',
          ],
        );
        try {
          final googleUser = await googleSignIn.signIn();
          final googleAuth = await googleUser!.authentication;
          final credential = GoogleAuthProvider.credential(
            accessToken: googleAuth.accessToken,
            idToken: googleAuth.idToken,
          );
          await _auth.signInWithCredential(credential);
        } catch (e) {
          log(e.toString());
        }
      }

      return _auth.currentUser!;
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    if (Platform.isAndroid || Platform.isIOS) {
      await GoogleSignIn().signOut();
    }
  }

  // User Stream listener

  Future<UpUser?> listenToUser({required String id, required Function(UpUser user) listener}) async {
    return await _dataController.listenToUser(id: id, listener: listener);
  }

  void sendPasswordResetEmail(String email) {
    try {
      _auth.sendPasswordResetEmail(email: email);
    } on Exception catch (_) {
      rethrow;
    }
  }

  createUser({
    required String email,
    required fullName,
    String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) {
    // * Create user in database if user does not exist
    _dataController.createUser(
      email: email,
      fullName: fullName,
      phoneNumber: phoneNumber,
      uid: _auth.currentUser!.uid,
      profilePictureUrl: profilePictureUrl,
    );
  }
}
