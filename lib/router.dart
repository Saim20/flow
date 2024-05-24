import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/app.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/Pro/pro.dart';
import 'package:third_eye/src/pages/setter/home/entries/entries_view.dart';
import 'package:third_eye/src/pages/setter/home/list/list_view.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';

import 'src/pages/setter/setter.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
    GlobalKey(debugLabel: 'shell');

class AppRouter {
  final DataController dataController;
  final AuthController authController;
  late GoRouter router;

  AppRouter({
    required this.dataController,
    required this.authController,
  }) {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      routes: [
        ShellRoute(
          navigatorKey: _shellNavigator,
          routes: [
            GoRoute(
              path: Setter.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: Setter(
                  authController: authController,
                  dataController: dataController,
                ),
              ),
            ),
            GoRoute(
              path: ProfileView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ProfileView(
                  authController: authController,
                )
              )),
            GoRoute(
              path: EntriesView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: EntriesView(
                  dataController: dataController,
                ),
              ),
            ),
            GoRoute(
              path: ListsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ListsView(
                  dataController: dataController,
                ),
              ),
            ),
            GoRoute(path: ProView.routeName
            , pageBuilder: (context, state) => const NoTransitionPage(
              child: ProView(),
            ),
            ),
          ],
          builder: (context, state, child) {
            return Nav(
              dataController: dataController,
              authController: authController,
              child: child,
            );
          },
        )
      ],
    );
  }
}
