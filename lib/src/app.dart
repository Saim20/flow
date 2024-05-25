import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/pages/setter/home/data.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/custom_nav_drawer.dart';
import 'package:third_eye/src/widgets/greetings_panel.dart';
import 'package:third_eye/src/widgets/logo_white.dart';
import 'package:third_eye/src/widgets/third_eye_logo.dart';

import 'controllers/settings/settings_controller.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

/// The Widget that configures your application.
class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.settingsController,
    required this.authController,
    required this.dataController,
    required this.appRouter,
  });

  final SettingsController settingsController;
  final AuthController authController;
  final DataController dataController;
  final AppRouter appRouter;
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
        return MaterialApp.router(
          scrollBehavior: MyCustomScrollBehavior(),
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

          routerConfig: appRouter.router,

          // Define a function to handle named routes in order to support
          // Flutter web url navigation and deep linking.
          // onGenerateRoute: (RouteSettings routeSettings) {
          //   return MaterialPageRoute<void>(
          //     settings: routeSettings,
          //     builder: (BuildContext context) {
          //       return Nav(
          //         dataController: dataController,
          //         authController: authController,
          //         child: getPage(routeSettings),
          //       );
          //     },
          //   );
          // },
        );
      },
    );
  }

  // Widget getPage(RouteSettings routeSettings) {
  //   switch (routeSettings.name) {
  //     case SettingsView.routeName:
  //       return SettingsView(controller: settingsController);
  //     case SignUpView.routeName:
  //       return SignUpView(
  //         authController: authController,
  //       );
  //     case ProfileView.routeName:
  //       return ProfileView(
  //         authController: authController,
  //       );
  //     case ForgotPasswordView.routeName:
  //       return ForgotPasswordView(
  //         authController: authController,
  //       );
  //     case AccountEntryView.routeName:
  //       return AccountEntryView(
  //         data: routeSettings.arguments as Map<String, String>,
  //         dataController: dataController,
  //       );
  //     // case HomeView.routeName:
  //     //   return const HomeView();
  //     case EntriesView.routeName:
  //       return EntriesView(
  //         dataController: dataController,
  //       );
  //     case ListsView.routeName:
  //       return ListsView(
  //         dataController: dataController,
  //       );
  //     case Setter.routeName:
  //     default:
  //       return Setter(
  //         authController: authController,
  //         dataController: dataController,
  //       );
  //   }
  // }
}

class Nav extends StatefulWidget {
  const Nav({
    super.key,
    required this.dataController,
    required this.authController,
    required this.child,
  });

  final DataController dataController;
  final AuthController authController;
  final Widget child;

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  @override
  void initState() {
    widget.dataController.addListener(() {
      setState(() {});
    });
    widget.authController.addListener(() {
      setState(() {});
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var showLoading = (widget.authController.loggedIn == true &&
        widget.authController.user == null);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: screenWidth(context),
            height: screenHeight(context),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomLeft,
                  colors: gradientColors),
            ),
          ),
          Row(
            children: [
              Builder(builder: (context) {
                if (showLoading) {
                  return const SizedBox();
                }

                // * Check if user is logged in
                if (!widget.authController.loggedIn) {
                  return SizedBox(
                    width: screenWidth(context) / 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 50),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const LogoWhite(),
                          const SizedBox(
                            height: 10,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          SvgPicture.asset(
                              'assets/images/supercharge.svg'), // TODO: change this to something more visually pleasant
                          const Text(
                            'your business growth with',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const ThirdEyeLogo(),
                        ],
                      ),
                    ),
                  );
                } else {
                  return CustomNavDrawer(
                    authController: widget.authController,
                  );
                }
              }),
              Expanded(
                child: ClipRRect(
                  borderRadius: showLoading
                      ? const BorderRadius.only(
                          topLeft: Radius.circular(0),
                          bottomLeft: Radius.circular(0),
                        )
                      : const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomLeft: Radius.circular(20),
                        ),
                  child: Scaffold(
                    //main app body
                    body: Column(
                      children: [
                        widget.authController.loggedIn &&
                                widget.authController.user != null
                            ? Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(30, 30, 30, 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Greetings, ${widget.authController.user!.fullname}!',
                                      style: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.notifications,
                                            size: 40,
                                          ),
                                          onPressed: () {
                                            // TODO Notifications
                                          },
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            context.go(ProfileView.routeName);
                                          },
                                          icon: CircleAvatar(
                                            radius: 20,
                                            backgroundImage: widget
                                                .authController
                                                .user!
                                                .profilePicture,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            : const SizedBox(),
                        Expanded(
                          child: widget.child,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// useless
// class WideNavRail extends StatefulWidget {
//   const WideNavRail({
//     super.key,
//     required this.authController,
//   });

//   final AuthController authController;
//   @override
//   State<WideNavRail> createState() => _WideNavRailState();
// }

// class _WideNavRailState extends State<WideNavRail> {
//   final PageController _pageController =
//       PageController(); // TODO somehow get page controller instance made in HomeView
//   //late int test = 0;
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 350,
//       child: NavigationRail(
//         unselectedLabelTextStyle: const TextStyle(color: Colors.white),
//         unselectedIconTheme: const IconThemeData(color: Colors.white),
//         selectedLabelTextStyle: TextStyle(color: buttonColor),
//         indicatorColor: buttonColor,

//         leading: GreetingsPanel(
//           authController: widget.authController,
//         ),

//         backgroundColor: Colors.transparent,

//         selectedIndex: _pageController.hasClients
//             ? _pageController.page!.round()
//             : 0, //page no double ken?XD
//         extended: true,
//         destinations: destinationsData.map((e) {
//           return NavigationRailDestination(
//             icon: Padding(
//               padding: const EdgeInsets.only(bottom: 5),
//               child: Icon(e.values.first),
//             ),
//             label: Text(e.keys.first),
//           );
//         }).toList(),
//         onDestinationSelected: (int index) {
//           _pageController.animateToPage(
//             index,
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeInOut,
//           );
//         },
//       ),
//     );
//   }
// }
