import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/home/destinations/entries/account_entry_view.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/pages/setter/login/forgot_password/forgot_password_view.dart';
import 'package:third_eye/src/pages/setter/setter.dart';
import 'package:third_eye/src/pages/setter/login/signup/sign_up_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/pages/visualization/visualization_view.dart';

import 'controllers/settings/settings_controller.dart';
import 'pages/settings/settings_view.dart';

/// The Widget that configures your application.
class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.settingsController,
    required this.authController,
    required this.dataController,
  });

  final SettingsController settingsController;
  final AuthController authController;
  final DataController dataController;
  static const Color textColor = Color.fromARGB(255, 0x00, 0x25, 0x68);

  @override
  Widget build(BuildContext context) {
    // Glue the SettingsController to the MaterialApp.
    //
    // The ListenableBuilder Widget listens to the SettingsController for changes.
    // Whenever the user updates their settings, the MaterialApp is rebuilt.
    return ListenableBuilder(
      listenable: settingsController,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          // Providing a restorationScopeId allows the Navigator built by the
          // MaterialApp to restore the navigation stack when a user leaves and
          // returns to the app after it has been killed while running in the
          // background.
          restorationScopeId: 'app',

          // Provide the generated AppLocalizations to the MaterialApp. This
          // allows descendant Widgets to display the correct translations
          // depending on the user's locale.
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''), // English, no country code
          ],

          // Use AppLocalizations to configure the correct application title
          // depending on the user's locale.
          //
          // The appTitle is defined in .arb files found in the localization
          // directory.
          onGenerateTitle: (BuildContext context) =>
              AppLocalizations.of(context)!.appTitle,

          // Define a light and dark color theme. Then, read the user's
          // preferred ThemeMode (light, dark, or system default) from the
          // SettingsController to display the correct theme.
          theme: lightTheme.copyWith(
            textTheme: Theme.of(context).textTheme.apply(
                  bodyColor: textColor,
                  displayColor: textColor,
                ),
          ),
          // darkTheme: darkTheme,
          themeMode: settingsController.themeMode,

          // Disable debug checked mode banner
          debugShowCheckedModeBanner: false,

          // Define a function to handle named routes in order to support
          // Flutter web url navigation and deep linking.
          onGenerateRoute: (RouteSettings routeSettings) {
            return MaterialPageRoute<void>(
              settings: routeSettings,
              builder: (BuildContext context) {
                log(routeSettings.name ?? 'none');
                switch (routeSettings.name) {
                  case SettingsView.routeName:
                    return SettingsView(controller: settingsController);
                  case VisualizationView.routeName:
                    return const VisualizationView();
                  case SignUpView.routeName:
                    return SignUpView(
                      authController: authController,
                    );
                  case ProfileView.routeName:
                    return ProfileView(
                      authController: authController,
                    );
                  case ForgotPasswordView.routeName:
                    return ForgotPasswordView(
                      authController: authController,
                    );
                  case AccountEntryView.routeName:
                    return AccountEntryView(data: routeSettings.arguments as Map<String, String>,
                    dataController: dataController,);

                  case Setter.routeName:
                  default:
                    return Setter(
                      authController: authController,
                      dataController: dataController,
                    );
                  
                }
              },
            );
          },
        );
      },
    );
  }
}
