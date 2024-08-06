import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:third_eye/data/firebase_options.dart';
import 'package:third_eye/services/router.dart';
import 'package:third_eye/services/auth_controller.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/services/settings_service.dart';

import 'app.dart';
import 'services/settings_controller.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set up the SettingsController, which will glue user settings to multiple
  // Flutter Widgets.
  final settingsController = SettingsController(SettingsService());

  // Load the user's preferred theme while the splash screen is displayed.
  // This prevents a sudden theme change when the app is first displayed.
  await settingsController.loadSettings();

  dataController.setAuthController(authController);

  // * Add listener for user auth state changes
  authController.registerAuthListener();

  final appRouter = AppRouter(
  );

  // Run the app and pass in the SettingsController. The app listens to the
  // SettingsController for changes, then passes it further down to the
  // SettingsView.
  runApp(MyApp(
    settingsController: settingsController,
    appRouter: appRouter,
  ));
}
