import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flow/constants/firebase_options.dart';
import 'package:flow/services/router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/settings/settings_service.dart';
import 'package:url_strategy/url_strategy.dart';

import 'app.dart';
import 'services/settings/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();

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

  final appRouter = AppRouter();


  // Run the app and pass in the SettingsController. The app listens to the
  // SettingsController for changes, then passes it further down to the
  // SettingsView.
  runApp(MyApp(
    settingsController: settingsController,
    appRouter: appRouter,
  ));
}
