import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:third_eye/src/controllers/data_controller.dart';
import 'package:third_eye/src/models/up_user.dart';
import 'package:http/http.dart' as http;

class AuthService {
  final SupabaseClient _supabaseClient;
  final DataController _dataController;
  late final GoTrueClient auth;

  AuthService(this._supabaseClient, this._dataController) {
    auth = _supabaseClient.auth;
  }

  void authListener(Function(User?) listener) {
    auth.onAuthStateChange.listen(
      (event) {
        if (event.session != null) {
          listener(event.session!.user);
        } else {
          listener(null);
        }
      },
    );
  }

  Future<User?> signUp(String email, String password, String fullName,
      String phoneNumber) async {
    try {
      // * Sign up
      final response = await auth.signUp(password: password, email: email);

      // // * Sign in after signing up
      // await auth.signInWithPassword(password: password, email: email);

      // // * Set user metadata
      // auth.updateUser(
      //   UserAttributes(
      //     data: {
      //       'full_name': fullName,
      //     },
      //     phone: phoneNumber,
      //   ),
      // );

      // * Create user in database
      _dataController.createUser(
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        id: response.user!.id,
      );

      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final response =
          await auth.signInWithPassword(password: password, email: email);
      return response.user;
    } on Exception {
      rethrow;
    }
  }

  Future<User> signInWithGoogle() async {
    /// Web Client ID that you registered with Google Cloud.
    const webClientId =
        '631680094555-2psqisimlsqt3qeni8qli0vt4fuech4a.apps.googleusercontent.com';

    /// iOS Client ID that you registered with Google Cloud.
    const iosClientId =
        '631680094555-2psqisimlsqt3qeni8qli0vt4fuech4a.apps.googleusercontent.com';

    // Google sign in on Android will work without providing the Android
    // Client ID registered on Google Cloud.

    final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId: iosClientId,
        serverClientId: webClientId,
        scopes: [
          'email',
          'https://www.googleapis.com/auth/user.phonenumbers.read',
        ]);
    final googleUser = await googleSignIn.signIn();
    final googleAuth = await googleUser!.authentication;
    final accessToken = googleAuth.accessToken;
    final idToken = googleAuth.idToken;

    if (accessToken == null) {
      throw const AuthException('No Access Token found.');
    }
    if (idToken == null) {
      throw const AuthException('No ID Token found.');
    }

    await _supabaseClient.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
    final http.Response response = await http.get(
      Uri.parse(
        'https://people.googleapis.com/v1/people/me?personFields=phoneNumbers,emailAddresses,names,addresses',
      ),
      headers: await googleUser.authHeaders,
    );
    if (response.statusCode != 200) {
      log('People API ${response.statusCode} response: ${response.body}');
    }
    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;
    _supabaseClient.auth.updateUser(
      UserAttributes(
        data: {
          'full_name': data['names'][0]['displayName'],
        },
        phone: data['phoneNumbers']?[0]?['value'] ?? '',
      ),
    );
    return _supabaseClient.auth.currentUser!;
  }

  Future<void> signOut() async {
    await auth.signOut();
    if (Platform.isAndroid || Platform.isIOS) {
      await GoogleSignIn().signOut();
    }
  }

  Future<UpUser?> getUser(String email) async {
    return await _dataController.getUser(email);
  }

  void sendPasswordResetEmail(String email) {
    try {
      auth.resetPasswordForEmail(email);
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
    // * Create user in database
    _dataController.createUser(
      email: email,
      fullName: fullName,
      phoneNumber: phoneNumber,
      id: auth.currentUser!.id,
      profilePictureUrl: profilePictureUrl,
    );
  }
}
