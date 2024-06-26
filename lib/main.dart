import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:third_eye/firebase_options.dart';
import 'package:third_eye/router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/auth/auth_service.dart';

import 'src/app.dart';
import 'src/controllers/data/data_controller.dart';
import 'src/controllers/settings/settings_controller.dart';
import 'src/controllers/settings/settings_service.dart';

void main() async {
  // // Supabase credentials
  // const supabaseUrl = 'https://jjgrrstgpxnuwzixllfu.supabase.co';
  // const supabaseAnonKey =
  //     'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpqZ3Jyc3RncHhudXd6aXhsbGZ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MTIwNDc4MzQsImV4cCI6MjAyNzYyMzgzNH0.lS2JilCd48yaS-d8hhudLjkPdEnFSfH05T1O1ODCHS0';
  // // initiate supabase
  // Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set up the SettingsController, which will glue user settings to multiple
  // Flutter Widgets.
  final settingsController = SettingsController(SettingsService());

  // Load the user's preferred theme while the splash screen is displayed.
  // This prevents a sudden theme change when the app is first displayed.
  await settingsController.loadSettings();

  final dataController = DataController();

  final authController = AuthController(AuthService(
    dataController,
  ));

  dataController.setAuthController(authController);

  // * Add listener for user auth state changes
  authController.registerAuthListener();

  final appRouter = AppRouter(
    dataController: dataController,
    authController: authController,
  );

  // Run the app and pass in the SettingsController. The app listens to the
  // SettingsController for changes, then passes it further down to the
  // SettingsView.
  runApp(MyApp(
    settingsController: settingsController,
    authController: authController,
    dataController: dataController,
    appRouter: appRouter,
  ));
}
