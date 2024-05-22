import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/pages/setter/home/data.dart';
import 'package:third_eye/src/pages/setter/home/destinations/entries/account_entry_view.dart';
import 'package:third_eye/src/pages/setter/home/home_view.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/pages/setter/login/forgot_password/forgot_password_view.dart';
import 'package:third_eye/src/pages/setter/login/login_view.dart';
import 'package:third_eye/src/pages/setter/setter.dart';
import 'package:third_eye/src/pages/setter/login/signup/sign_up_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/pages/visualization/visualization_view.dart';
import 'package:third_eye/src/widgets/logo_white.dart';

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
                    return AccountEntryView(
                      data: routeSettings.arguments as Map<String, String>,
                      dataController: dataController,
                    );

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

class WebNav extends StatelessWidget {
  const WebNav(
      {required this.route, super.key, required this.data, required this.auth});

  final DataController data;
  final AuthController auth;
  final String route;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: screenHeight(context),
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 2,
            colors: [
              Color.fromARGB(255, 0x0b, 0x1d, 0x33),
              Color.fromARGB(255, 0x00, 0x23, 0x66),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const LogoWhite(),

              webScreen(data, auth),

              // else const Text('Upturn')
            ],
          ),
        ),
      ),
    );
  }

  Widget webScreen(
      DataController dataController, AuthController authController) {
    if (dataController.dbInitialized == true) {
      authController.registerAuthListener();

      return const Text('Upturn');
    }
    // * Wait for the database to initialize
    if (dataController.dbInitialized == false ||
        (authController.loggedIn == true && authController.user == null)) {
      return const Text("Login");
    }

    // * Check if user is logged in
    if (authController.loggedIn == false) {
      return const Text("Loading");
    } else {
      // * User is logged in
      return const NavRail();
    }
  }
}

class NavRail extends StatefulWidget {
  const NavRail({
    super.key,
  });

  @override
  State<NavRail> createState() => _NavRailState();
}

class _NavRailState extends State<NavRail> {
  List<NavigationRailDestination> destinations = destinationsData
      .map((e) => NavigationRailDestination(
            icon: Icon(e['Home']),
            label: Text(e.keys.first),
          ))
      .toList();
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return NavigationRail(
        destinations: destinations,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            selectedIndex = index;
          });
        });
  }
}
